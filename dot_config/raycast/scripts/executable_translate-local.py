#!/usr/bin/python3

# @raycast.schemaVersion 1
# @raycast.title Translate (local PLaMo)
# @raycast.mode fullOutput
# @raycast.packageName PLaMo
# @raycast.icon 🌐
# @raycast.argument1 { "type": "text", "placeholder": "Text (empty: clipboard)", "optional": true }

# Why not jq/requests: only the system python3 and its stdlib are guaranteed on a fresh Mac.

import json
import os
import subprocess
import sys
import urllib.error
import urllib.request

URL = os.environ.get("LLAMA_TRANSLATE_URL", "http://127.0.0.1:8089/v1/chat/completions")
MODEL = os.environ.get("LLAMA_TRANSLATE_MODEL", "plamo-3-translate-8b-Q4_K_M")

text = sys.argv[1] if len(sys.argv) > 1 and sys.argv[1].strip() else subprocess.run(
    ["pbpaste"], capture_output=True, text=True
).stdout
if not text.strip():
    sys.exit("No input: pass text or copy something first.")

body = json.dumps(
    {"model": MODEL, "messages": [{"role": "user", "content": text}], "temperature": 0}
).encode()
request = urllib.request.Request(URL, body, {"Content-Type": "application/json"})
try:
    # A cold start loads the model first, so the timeout has to be generous.
    with urllib.request.urlopen(request, timeout=180) as response:
        result = json.load(response)["choices"][0]["message"]["content"].strip()
except (urllib.error.URLError, TimeoutError) as error:
    sys.exit(f"llama-server is unreachable ({error}). Check: launchctl print gui/$(id -u)/dev.m1sk9.llama-server")

subprocess.run(["pbcopy"], input=result, text=True)
print(result)

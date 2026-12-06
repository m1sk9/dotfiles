#!/usr/bin/python3

# @raycast.schemaVersion 1
# @raycast.title Translate (local PLaMo)
# @raycast.mode fullOutput
# @raycast.packageName PLaMo
# @raycast.icon 🌐
# @raycast.argument1 { "type": "text", "placeholder": "Text (empty: clipboard)", "optional": true }

# Why not jq/requests: only the system python3 and its stdlib are guaranteed on a fresh Mac.
# Why not a percentage: the output length is unknown until generation ends, so any figure
# would be a guess. Streaming the text as it is generated is the honest progress signal.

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
text = text.strip()
if not text:
    sys.exit("No input: pass text or copy something first.")

print(f"【原文】\n{text}\n\n【訳】", flush=True)

body = json.dumps(
    {
        "model": MODEL,
        "messages": [{"role": "user", "content": text}],
        "temperature": 0,
        "stream": True,
    }
).encode()
request = urllib.request.Request(URL, body, {"Content-Type": "application/json"})

chunks = []
timings = {}
try:
    # A cold start loads the model before the first token, so the timeout has to be generous.
    with urllib.request.urlopen(request, timeout=180) as response:
        for raw in response:
            line = raw.decode().strip()
            if not line.startswith("data: ") or line == "data: [DONE]":
                continue
            event = json.loads(line[len("data: "):])
            timings = event.get("timings", timings)
            for choice in event["choices"]:
                piece = choice["delta"].get("content")
                if piece:
                    chunks.append(piece)
                    print(piece, end="", flush=True)
except (urllib.error.URLError, TimeoutError) as error:
    sys.exit(f"\nllama-server is unreachable ({error}). Check: launchctl print gui/$(id -u)/dev.m1sk9.llama-server")

result = "".join(chunks).strip()
subprocess.run(["pbcopy"], input=result, text=True)

if timings:
    print(
        f"\n\n({MODEL} · {timings['predicted_n']} tokens · "
        f"{timings['predicted_ms'] / 1000:.1f}s · {timings['predicted_per_second']:.1f} tok/s)"
    )

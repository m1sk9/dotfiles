#!/usr/bin/python3

# @raycast.schemaVersion 1
# @raycast.title Translate (local PLaMo)
# @raycast.mode fullOutput
# @raycast.packageName PLaMo
# @raycast.icon 🌐
# @raycast.argument1 { "type": "text", "placeholder": "Text (empty: clipboard)", "optional": true }

# Why not jq/requests: only the system python3 and its stdlib are guaranteed on a fresh Mac.
# Why the percentage is an estimate: the output length is unknown until generation ends, so
# it is guessed from the input length (measured on the 8B model: ja->en ~0.4 and en->ja
# ~0.17 tokens per character, with +-30% spread) and capped at 99% until the end.
# Why not redraw one line with \r: Raycast documents ANSI colors in fullOutput but says
# nothing about \r, so progress is printed as separate milestone lines instead.

import json
import os
import re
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

print(f"【原文】\n{text}\n", flush=True)

# Hiragana, katakana and CJK ideographs mean the target language is English.
tokens_per_char = 0.4 if re.search(r"[\u3040-\u30ff\u4e00-\u9fff]", text) else 0.17
expected_tokens = max(len(text) * tokens_per_char, 4)
MILESTONE = 20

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
reported = 0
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
                    percent = min(99, len(chunks) * 100 // expected_tokens)
                    while reported + MILESTONE <= percent:
                        reported += MILESTONE
                        bar = "▰" * (reported // MILESTONE) + "▱" * (100 // MILESTONE - reported // MILESTONE)
                        print(f"{bar} ~{reported}%", flush=True)
except (urllib.error.URLError, TimeoutError) as error:
    sys.exit(f"\nllama-server is unreachable ({error}). Check: launchctl print gui/$(id -u)/dev.m1sk9.llama-server")

result = "".join(chunks).strip()
subprocess.run(["pbcopy"], input=result, text=True)
print(f"▰▰▰▰▰ 100%\n\n【訳】\n{result}")

if timings:
    print(
        f"\n({MODEL} · {timings['predicted_n']} tokens · "
        f"{timings['predicted_ms'] / 1000:.1f}s · {timings['predicted_per_second']:.1f} tok/s)"
    )

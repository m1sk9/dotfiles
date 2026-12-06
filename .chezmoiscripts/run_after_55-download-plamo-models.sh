#!/bin/sh
# Why not exit non-zero on a failed download: a flaky network must not block the rest of
# `chezmoi apply`. The file only appears under its final name after the sha256 check, so
# the next apply resumes the partial file via `curl -C -`.
# Why not run_once_/run_onchange_: both record success even after a skip, so a failed
# download would never be retried.
set -u

[ "$(uname -s)" = Darwin ] || exit 0

dir="$HOME/models/plamo-translate"
mkdir -p "$dir"

# repo revision file sha256
fetch() {
  repo=$1 rev=$2 file=$3 sha=$4
  [ -f "$dir/$file" ] && return 0
  echo "downloading $file"
  if curl -fL --http1.1 -C - -sS -o "$dir/$file.part" \
      "https://huggingface.co/$repo/resolve/$rev/$file" \
    && echo "$sha  $dir/$file.part" | shasum -a 256 -c - >/dev/null; then
    mv "$dir/$file.part" "$dir/$file"
  else
    echo "warning: $file was not downloaded or failed verification; will retry on next apply" >&2
  fi
}

fetch pfnet/plamo-3-translate-2b-GGUF caf0267797e8a4ae418e7d8c480746be2ea6040c \
  plamo-3-translate-2b-Q4_K_M.gguf 1ffd9073afcc70e35ccc942428aa2b73d7aa2b9ea779bf504b775369e0276c13
fetch pfnet/plamo-3-translate-8b-GGUF 724c63780fbdbd821c86d7b3378a630b10176246 \
  plamo-3-translate-8b-Q4_K_M.gguf 94e5d3f91b421f7c8900ddaac27b11a19f7441426c954bbb25a2fd60a1640187

exit 0

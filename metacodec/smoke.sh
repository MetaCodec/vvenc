#!/usr/bin/env bash
set -euo pipefail

work="$(mktemp -d)"
trap 'rm -r "$work"' EXIT
ffmpeg -hide_banner -loglevel error -f lavfi -i 'testsrc2=size=128x96:rate=24' \
  -frames:v 12 -pix_fmt yuv420p "$work/source.y4m"
"$1" -i "$work/source.y4m" -o "$work/stream.266" --preset faster --qp 32 \
  --threads 2 --decodedpicturehash 1 -v 1
test -s "$work/stream.266"
"$2" -b "$work/stream.266" -o "$work/decoded.yuv" -t 2 -dph -v 1
test "$(wc -c < "$work/decoded.yuv")" -eq "$((128 * 96 * 3 * 12))"

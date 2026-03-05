#!/usr/bin/env bash
set -e

[[ -z "$1" ]] && { echo "Usage: vid-eq-audio <input> [output]"; exit 1; }

in="$1"
out="${2:-output.mp4}"

ffmpeg -i "$in" \
  -af "aresample=48000,\
adeclick=t=2:w=30:o=60:a=2:b=2:m=a,\
afftdn=nf=-25,\
lowpass=f=9000,\
loudnorm=I=-30:TP=-2:LRA=15" \
  -ar 48000 \
  -c:v copy \
  -c:a aac -b:a 192k \
  "$out"

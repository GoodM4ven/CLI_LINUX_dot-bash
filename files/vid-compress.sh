#!/usr/bin/env bash
set -e

usage() {
  echo "Usage: vid-compress [-1080|-720] [-lq] <input> [output]"
  exit 1
}

scale_filter=""
crf=28
preset="slow"

while [[ "$1" == -* ]]; do
  case "$1" in
    -1080)
      scale_filter="scale=-2:1080"
      shift
      ;;
    -720)
      scale_filter="scale=-2:720"
      shift
      ;;
    -lq)
      crf=30   # slightly lower quality, noticeably smaller size
      shift
      ;;
    *)
      usage
      ;;
  esac
done

[[ -z "$1" ]] && usage

in="$1"
out="${2:-output.mp4}"

vf_args=()
[[ -n "$scale_filter" ]] && vf_args=(-vf "$scale_filter")

ffmpeg -i "$in" \
  "${vf_args[@]}" \
  -c:v libx265 -preset "$preset" -crf "$crf" \
  -x265-params log-level=error \
  -c:a aac -b:a 128k \
  "$out"

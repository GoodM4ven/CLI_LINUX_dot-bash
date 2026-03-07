#!/usr/bin/env bash
set -euo pipefail

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*"
}

usage() {
  echo "Usage: vid-compress [-1080|-720] [-lq] <input> [output]"
  exit 1
}

start_time=$(date +%s)

scale_filter=""
crf=23
preset="veryfast"

while [[ "${1:-}" == -* ]]; do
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
      crf=25
      shift
      ;;
    *)
      usage
      ;;
  esac
done

[[ -z "${1:-}" ]] && usage

in="$1"
out="${2:-output.mp4}"

log "Starting compression"
log "Input: $in"
log "Output: $out"
log "CRF: $crf"
[[ -n "$scale_filter" ]] && log "Scaling: $scale_filter"

vf_args=()
[[ -n "$scale_filter" ]] && vf_args=(-vf "$scale_filter")

log "Encoding..."

ffmpeg \
  -threads 0 \
  -hide_banner \
  -stats \
  -i "$in" \
  "${vf_args[@]}" \
  -map_metadata -1 \
  -c:v libx265 \
  -preset medium \
  -crf "$crf" \
  -x265-params "pools=16:frame-threads=4:wpp=1" \
  -tag:v hvc1 \
  -c:a aac -b:a 96k \
  -movflags +faststart \
  "$out"

end_time=$(date +%s)
duration=$((end_time - start_time))

log "Finished compression"
log "Total time: ${duration}s"
#!/usr/bin/env bash
set -euo pipefail

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*"
}

[[ -z "${1:-}" ]] && { echo "Usage: vid-eq-audio <input> [output]"; exit 1; }

start_time=$(date +%s)

in="$1"
out="${2:-output.mp4}"

log "Starting audio normalization"
log "Input: $in"
log "Output: $out"

log "Analyzing loudness..."

analysis=$(ffmpeg -hide_banner -i "$in" \
-af loudnorm=I=-16:TP=-2:LRA=11:print_format=json \
-f null - 2>&1 | sed -n '/^{/,$p')

input_i=$(echo "$analysis" | jq -r '.input_i')
input_tp=$(echo "$analysis" | jq -r '.input_tp')
input_lra=$(echo "$analysis" | jq -r '.input_lra')
input_thresh=$(echo "$analysis" | jq -r '.input_thresh')
offset=$(echo "$analysis" | jq -r '.target_offset')

log "Analysis complete"
log "Input I: $input_i, TP: $input_tp, LRA: $input_lra"

log "Processing audio..."

ffmpeg -hide_banner -stats -i "$in" \
-af "aresample=48000,\
afftdn=nf=-22,\
highpass=f=80,\
alimiter=limit=0.79,\
acompressor=threshold=-24dB:ratio=2:attack=10:release=80:makeup=4,\
loudnorm=I=-16:TP=-2:LRA=11:measured_I=$input_i:measured_TP=$input_tp:measured_LRA=$input_lra:measured_thresh=$input_thresh:offset=$offset:linear=true" \
-c:v copy \
-c:a aac -b:a 192k \
"$out"

end_time=$(date +%s)
duration=$((end_time - start_time))

log "Finished processing"
log "Total time: ${duration}s"
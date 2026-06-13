#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage:
  diarize.sh "/path/to/audio.wav" [output_dir] [engine]

Defaults:
  output_dir = ./transcript-output
  engine     = sortformer

The script writes JSON and RTTM outputs when supported by the installed Soniqo CLI.
USAGE
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" || $# -lt 1 ]]; then
  usage
  exit 0
fi

input="$1"
out_dir="${2:-transcript-output}"
engine="${3:-sortformer}"

if [[ ! -f "$input" ]]; then
  echo "Input file not found: $input"
  exit 1
fi

if command -v speech >/dev/null 2>&1; then
  cli="speech"
elif command -v audio >/dev/null 2>&1; then
  cli="audio"
else
  echo "Soniqo CLI not found. Run doctor.sh and install-soniqo.sh first."
  exit 1
fi

mkdir -p "$out_dir"

base="$(basename "$input")"
stem="${base%.*}"
json_out="$out_dir/${stem}.diarization.${engine}.json"
rttm_out="$out_dir/${stem}.diarization.${engine}.rttm"

echo "Running diarization with $cli, engine=$engine"

if "$cli" diarize "$input" --engine "$engine" --json -o "$json_out"; then
  echo "JSON output: $json_out"
else
  echo "JSON diarization command failed. Trying without -o; output will stream to terminal."
  "$cli" diarize "$input" --engine "$engine" --json | tee "$json_out"
fi

if "$cli" diarize "$input" --engine "$engine" --rttm -o "$rttm_out"; then
  echo "RTTM output: $rttm_out"
else
  echo "RTTM output was not produced by this CLI version."
fi

echo "Done."

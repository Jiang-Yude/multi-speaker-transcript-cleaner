#!/usr/bin/env bash
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "This installer currently targets macOS."
  exit 1
fi

if [[ "$(uname -m)" != "arm64" ]]; then
  echo "Soniqo requires Apple Silicon for the recommended workflow."
  exit 1
fi

if [[ ! -x "/opt/homebrew/bin/brew" ]]; then
  echo "Native ARM Homebrew was not found at /opt/homebrew/bin/brew."
  echo "Install Homebrew first, then rerun this script."
  exit 1
fi

BREW="/opt/homebrew/bin/brew"

echo "Installing Soniqo speech CLI..."
if "$BREW" install soniqo/tap/speech; then
  echo "Soniqo installed via soniqo/tap/speech."
else
  echo "Direct install failed. Trying tap + install fallback..."
  "$BREW" tap soniqo/speech https://github.com/soniqo/speech-swift
  "$BREW" install speech
fi

if command -v speech >/dev/null 2>&1; then
  speech --help >/dev/null || true
  echo "Soniqo CLI ready: speech"
elif command -v audio >/dev/null 2>&1; then
  audio --help >/dev/null || true
  echo "Soniqo CLI ready: audio"
else
  echo "Install finished, but no speech/audio command was found on PATH."
  echo "Open a new terminal or check Homebrew PATH."
  exit 1
fi

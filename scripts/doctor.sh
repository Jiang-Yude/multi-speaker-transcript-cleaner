#!/usr/bin/env bash
set -euo pipefail

ok() { printf "[OK] %s\n" "$1"; }
warn() { printf "[WARN] %s\n" "$1"; }
fail() { printf "[FAIL] %s\n" "$1"; }

overall=0

if [[ "$(uname -s)" == "Darwin" ]]; then
  ok "macOS detected"
else
  fail "This Soniqo-first workflow currently expects macOS."
  overall=1
fi

arch="$(uname -m)"
if [[ "$arch" == "arm64" ]]; then
  ok "Apple Silicon detected"
else
  fail "Apple Silicon is required for the recommended Soniqo workflow. Current arch: $arch"
  overall=1
fi

macos_version="$(sw_vers -productVersion 2>/dev/null || true)"
major="${macos_version%%.*}"
if [[ -n "$macos_version" && "$major" =~ ^[0-9]+$ && "$major" -ge 15 ]]; then
  ok "macOS version is $macos_version"
else
  fail "macOS 15 or later is recommended. Current version: ${macos_version:-unknown}"
  overall=1
fi

if [[ -x "/opt/homebrew/bin/brew" ]]; then
  ok "ARM Homebrew found at /opt/homebrew/bin/brew"
elif command -v brew >/dev/null 2>&1; then
  warn "Homebrew found, but not at /opt/homebrew/bin/brew. Soniqo requires native ARM Homebrew."
else
  fail "Homebrew not found."
  overall=1
fi

if command -v speech >/dev/null 2>&1; then
  ok "Soniqo CLI found: speech"
elif command -v audio >/dev/null 2>&1; then
  ok "Soniqo CLI found: audio"
else
  warn "Soniqo CLI not found. Run install-soniqo.sh if environment checks above are OK."
fi

if command -v ffmpeg >/dev/null 2>&1; then
  ok "ffmpeg found"
else
  warn "ffmpeg not found. It is useful for audio conversion, but Soniqo install is checked separately."
fi

exit "$overall"

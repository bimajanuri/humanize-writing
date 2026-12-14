#!/bin/sh
# Installs the anymd CLI if it is missing. Used by the VOICE setup (CLI agents).
# Safe to re-run: exits early when anymd is already available.

set -e

mkdir -p "$HOME/.config/humanize-writing/voice/samples"

if command -v anymd >/dev/null 2>&1; then
  echo "anymd already installed: $(anymd version)"
else
  echo "anymd not found. Installing..."
  if command -v brew >/dev/null 2>&1 && brew install sylphxai/tap/anymd; then
    :
  elif command -v npm >/dev/null 2>&1 && npm install -g @sylphx/anymd; then
    :
  elif command -v pipx >/dev/null 2>&1 && pipx install anymd; then
    :
  elif command -v uv >/dev/null 2>&1 && uv tool install anymd; then
    :
  else
    echo "Could not install anymd automatically." >&2
    echo "Install one of these, then re-run this script:" >&2
    echo "  brew install sylphxai/tap/anymd" >&2
    echo "  npm install -g @sylphx/anymd" >&2
    echo "  pipx install anymd" >&2
    exit 1
  fi
  anymd version
fi

echo "Voice storage ready: $HOME/.config/humanize-writing/voice/"

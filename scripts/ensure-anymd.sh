#!/bin/sh
# Installs the anymd CLI if it is missing. Used by the VOICE setup (CLI agents).

set -e

mkdir -p "$HOME/.config/humanize-writing/voice/samples"

if command -v anymd >/dev/null 2>&1; then
  echo "anymd already installed: $(anymd version)"
else
  echo "anymd not found. Installing..."
  if command -v brew >/dev/null 2>&1 && brew install anymd; then
    :
  elif command -v npm >/dev/null 2>&1 && npm install -g @sylphx/anymd; then
    :
  else
    echo "Could not install anymd automatically. Install Homebrew or Node.js, then run: npm install -g @sylphx/anymd" >&2
    exit 1
  fi
  anymd version
fi

echo "Voice storage ready: $HOME/.config/humanize-writing/voice/"

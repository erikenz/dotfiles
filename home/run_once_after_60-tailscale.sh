#!/usr/bin/env bash
# Installed via the packages script; login is deliberately interactive.
set -euo pipefail
if ! tailscale status >/dev/null 2>&1; then
  echo "TailScale installed but not connected." >&2
  echo "Run once:  sudo tailscale login   (browser flow), then re-run: chezmoi apply" >&2
fi

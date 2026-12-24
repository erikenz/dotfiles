#!/usr/bin/env bash
# Installed via the packages script; login is deliberately interactive but
# stays inside the setup flow: confirm to log in now, or skip cleanly.
set -euo pipefail
tailscale status >/dev/null 2>&1 && exit 0

# Headless: no browser flow possible; note it and move on.
if ! [[ -t 0 ]] || ! command -v gum >/dev/null; then
  echo "TailScale not connected. To connect later, run: sudo tailscale login" >&2
  exit 0
fi

if gum confirm "TailScale is not connected. Log in now (sudo tailscale login)?" </dev/tty >/dev/tty; then
  sudo tailscale login </dev/tty
  tailscale status >/dev/null 2>&1 \
    && echo "TailScale connected." \
    || echo "Login did not complete - run 'sudo tailscale login' later." >&2
else
  echo "Skipped. To connect later, run: sudo tailscale login" >&2
fi
exit 0

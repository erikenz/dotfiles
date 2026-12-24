#!/usr/bin/env bash
# Guides SSH key setup on a fresh machine. Skips silently when a key exists.
set -euo pipefail
KEY="$HOME/.ssh/id_ed25519"

[[ -f $KEY ]] && exit 0

# Headless (no TTY / no gum): fail loudly so the next apply re-prompts.
if ! [[ -t 0 ]] || ! command -v gum >/dev/null; then
  echo "ERROR: $KEY is missing. Restore or generate it, then re-run: chezmoi apply" >&2
  exit 1
fi

choice=$(gum choose --header "SSH key setup - what do you want to do?" \
  "Restore an existing key (from vault / backup)" \
  "Generate a new ed25519 key" \
  "Skip for now (remind me on the next apply)") || choice=""

case $choice in
  "Restore an existing key"* )
    src=$(gum input --placeholder "Path to the private key file (e.g. /run/media/usb/id_ed25519)") </dev/tty
    [[ -f $src ]] || { echo "No such file: $src" >&2; exit 1; }
    install -d -m 700 "$HOME/.ssh"
    install -m 600 "$src" "$KEY"
    if [[ -f "${src}.pub" ]]; then
      install -m 644 "${src}.pub" "${KEY}.pub"
    else
      ssh-keygen -y -f "$KEY" > "${KEY}.pub"
    fi
    ;;
  "Generate a new ed25519 key" )
    ssh-keygen -t ed25519 -C "$(id -un)@$(hostname)" -f "$KEY"
    ;;
  * )
    echo "Skipping SSH setup - the next 'chezmoi apply' will ask again." >&2
    exit 1
    ;;
esac

# Optional: register the key with GitHub if gh is already authenticated.
if command -v gh >/dev/null && gh auth status >/dev/null 2>&1 \
   && gum confirm "Add the key to your GitHub account now?" </dev/tty >/dev/tty; then
  gh ssh-key add "$KEY.pub" --title "$(hostname)"
else
  echo "Reminder: add the key at github.com/settings/keys, or: gh ssh-key add $KEY.pub --title \$(hostname)" >&2
fi

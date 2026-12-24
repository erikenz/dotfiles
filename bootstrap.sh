#!/usr/bin/env bash
# ==============================================================================
# Omarchy dotfiles bootstrap
# ==============================================================================
set -euo pipefail

GITHUB_REPO="erikenz/dotfiles"
BRANCH="${CHEZMOI_BRANCH:-main}"

echo "==> Installing chezmoi if needed..."
if ! command -v chezmoi >/dev/null 2>&1; then
  if command -v pacman >/dev/null 2>&1; then
    # The Omalauncher guest runs as root and has no sudo.
    if [ "$(id -u)" -eq 0 ]; then SUDO=""; else SUDO="sudo"; fi
    $SUDO pacman -S --needed --noconfirm chezmoi
  else
    sh -c "$(curl -fsLS https://chezmoi.io/get)" -- -b "${HOME}/.local/bin"
    export PATH="${HOME}/.local/bin:${PATH}"
  fi
fi

echo "==> Applying dotfiles from ${GITHUB_REPO} (${BRANCH})..."
if [ -d "$HOME/.local/share/chezmoi/.git" ]; then
  chezmoi apply -v
else
  chezmoi init --apply --verbose --branch "${BRANCH}" "${GITHUB_REPO}"
fi

echo "==> Done."

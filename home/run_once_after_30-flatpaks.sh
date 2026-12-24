#!/usr/bin/env bash
# Flatpaks. run_once: re-runs automatically if it previously failed.
set -euo pipefail
flatpak list --user --app com.stremio.Stremio &>/dev/null \
  || flatpak install -y --user flathub com.stremio.Stremio

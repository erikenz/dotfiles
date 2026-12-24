#!/usr/bin/env bash
# Omarchy extras: shell plugins, defaults, web apps.
# run_onchange: editing the plugin list below re-runs this script.
set -euo pipefail

# Community plugins (git-managed; verify the source at the linked repo).
declare -A PLUGINS=(
  ["crmne.mpris"]="https://github.com/crmne/omarchy-mpris.git"
  ["crmne.omastats"]="https://github.com/crmne/omastats.git"
  ["io.github.elevate08.qs-bitwarden-cli"]="https://github.com/Elevate08/qs-bitwarden-cli.git"
  ["io.github.nobledoodle.omarchroma"]="https://github.com/NobleDoodle/omarchroma.git"
  ["omaconnect"]="https://github.com/jitendradara12/omaconnect.git"
  ["tmn73.calendar"]="https://github.com/tmn73/omarchy-calendar.git"
  ["x99.dockarchy"]="https://github.com/XNinety9/dockarchy.git"
  ["zeru.portwatch"]="https://github.com/ZerubbabelT/portwatch.git"
)

if [[ -t 0 ]] && command -v gum >/dev/null; then
  echo "Shell plugins - verify the source before selecting:" >&2
  for id in "${!PLUGINS[@]}"; do echo "  $id  ->  ${PLUGINS[$id]}" >&2; done
  selected=$(printf '%s\n' "${!PLUGINS[@]}" | gum choose --no-limit \
    --header "Select plugins to install (space toggles, enter confirms)" \
    --selected="$(IFS=,; echo "${!PLUGINS[*]}")" </dev/tty) || selected=""
else
  selected=$(printf '%s\n' "${!PLUGINS[@]}")   # headless: install all listed
fi

while IFS= read -r id; do
  [[ -n $id ]] || continue
  if [[ -d "$HOME/.config/omarchy/plugins/$id" ]]; then
    echo "  $id: already installed"
    continue
  fi
  omarchy plugin add "${PLUGINS[$id]}" --yes
done <<<"$selected"

# Defaults (idempotent re-assertions; vivaldi-as-browser comes from the
# tracked ~/.config/mimeapps.list).
omarchy default terminal ghostty
omarchy default editor nvim

# Preinstalled web apps we deliberately removed (a fresh install
# resurrects them; keep this list in sync with what we don't want).
omarchy webapp remove ChatGPT HEY Spotify 2>/dev/null || true

# User-added web apps.
omarchy webapp install "Gmail" "https://mail.google.com/" \
  "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/gmail.png" 2>/dev/null || true

#!/usr/bin/env bash
# Machine provisioning: everything installs through the omarchy CLI.
# run_onchange: editing any list below re-runs this script on the next apply.
# Headless runs (no TTY) install every group without prompting.
set -euo pipefail
want_prompt() { [[ -t 0 ]] && command -v gum >/dev/null; }

ask() {  # $1 = confirm question, $2 = summary line, $3 = function to run
  if want_prompt; then
    printf '%s\n' "$2" >&2
    if ! gum confirm "$1" </dev/tty >/dev/tty; then
      echo "  -> skipped group" >&2
      return 0
    fi
  fi
  "$3"
}

install_desktop() {
  omarchy install service tailscale
  omarchy install terminal ghostty
  omarchy install browser chromium
  omarchy install browser zen
  omarchy install editor zed
}

install_dev() {
  omarchy install dev-env python
  omarchy install dev-env java
  omarchy install dev-env rust
  omarchy install ai t3 code stable --no-launch
  omarchy install ai cli opencode
  omarchy install ai cli omp
  omarchy install ai cli agy
  omarchy pkg add pi-coding-agent     # not in the ai-cli catalog; omarchy repo
  omarchy pkg add clang               # rust crates with bindgen need libclang
  omarchy-pkg-add-curated cloudflare-cli github-cli
}

install_gaming() {
  omarchy install gaming steam
  omarchy install gaming heroic
  omarchy install gaming epic
  omarchy install gaming battlenet
  omarchy install gaming xbox-controllers
  omarchy install gaming tools        # MangoHud, Gamescope, GameMode (+lib32)
}

install_repo_pkgs() {
  omarchy pkg add \
    7zip adw-gtk-theme bottom chezmoi fuse2 google-cloud-cli \
    googleworkspace-cli intel-lpmd kdeconnect lazydocker \
    lftp libva-nvidia-driver nvidia-container-toolkit pnpm prismlauncher \
    python-plyvel rbw shellcheck vivaldi yazi \
    otf-geist-mono-nerd ttf-firacode-nerd
}

install_aur_pkgs() {
  omarchy pkg aur add \
    android-studio android-udev ferdium-bin flyline hyprchroma \
    pay-respects-bin proton-cachyos-slr reversal-icon-theme-git sq-bin vesktop-bin
}

ask "Desktop: tailscale, ghostty, chromium, zen, zed?" \
    "tailscale / ghostty / chromium / zen-browser / zed" install_desktop
ask "Dev: python, java, rust, T3 Code, agent CLIs?" \
    "dev-env python+java+rust / ai t3 code stable / ai cli opencode omp agy / pi-coding-agent / cloudflare-cli + github-cli (curated)" install_dev
ask "Gaming: steam, heroic, epic, battlenet, xbox controllers, perf tools?" \
    "steam / heroic / epic / battlenet / xbox-controllers / gaming tools" install_gaming
ask "23 packages from the Arch + omarchy repos?" \
    "7zip adw-gtk-theme bottom chezmoi fuse2 google-cloud-cli googleworkspace-cli intel-lpmd kdeconnect lazydocker lftp libva-nvidia-driver nvidia-container-toolkit pnpm prismlauncher python-plyvel rbw shellcheck vivaldi yazi otf-geist-mono-nerd ttf-firacode-nerd" install_repo_pkgs
ask "10 AUR packages (slower, built from source)?" \
    "android-studio android-udev ferdium-bin flyline hyprchroma pay-respects-bin proton-cachyos-slr reversal-icon-theme-git sq-bin vesktop-bin" install_aur_pkgs

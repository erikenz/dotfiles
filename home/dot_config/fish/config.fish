# Source CachyOS fish config if available
if test -f /usr/share/cachyos-fish-config/cachyos-config.fish
    source /usr/share/cachyos-fish-config/cachyos-config.fish
end

# Initialize Starship prompt
if command -q starship
    starship init fish | source
end

# Initialize mise tool manager
if command -q mise
    mise activate fish | source
end

# pi coding agent config directory (settings, auth, sessions, packages)
set -gx PI_CODING_AGENT_DIR "$HOME/.config/pi/agent"

# Default Editor (AstroNvim)
set -gx EDITOR "env NVIM_APPNAME=astronvim nvim"
set -gx VISUAL "env NVIM_APPNAME=astronvim nvim"

# Qt platform theme (Desktop Linux)
if test -n "$WAYLAND_DISPLAY" -o -n "$DISPLAY"
    set -gx QT_QPA_PLATFORMTHEME qt6ct
end

# pnpm
set -gx PNPM_HOME "$HOME/.local/share/pnpm"
if not contains "$PNPM_HOME/bin" $PATH
    set -gx PATH $PATH "$PNPM_HOME/bin"
end

# Android SDK
set -gx ANDROID_HOME "$HOME/Android/Sdk"
set -gx ANDROID_SDK_ROOT "$ANDROID_HOME"
for dir in "$ANDROID_HOME/emulator" "$ANDROID_HOME/platform-tools" "$ANDROID_HOME/cmdline-tools/latest/bin"
    if not contains $dir $PATH
        set -gx PATH $PATH $dir
    end
end

# Canonical Fish User Keybindings override
function fish_user_key_bindings
    # Remap default Fish clear-screen to Alt+L
    bind \el clear-screen
end

# Unified Upgrade Function (Shelly + Mise)
function upgrade
    echo "📦 Upgrading Arch, AUR, and Flatpaks via Shelly..."
    shelly upgrade $argv
    echo "⚡ Upgrading Mise tools (agy, etc.)..."
    mise upgrade
end

# Convenience 'n' function
function n
    if test (count $argv) -eq 0
        astronvim .
    else
        astronvim $argv
    end
end

# Interactive Neovim Distro Selector (requires fzf)
function nvims
    set -l config (string split " " "astronvim lazyvim" | fzf --prompt=" Select Neovim Config ❯ " --height=~40% --layout=reverse --border)
    if test -n "$config"
        env NVIM_APPNAME=$config nvim $argv
    end
end

# Two-Way Mobile <-> Laptop Clipboard Sync (Termux API <-> Wayland wl-clipboard)
function termux_clipboard_push --description "Push local Android clipboard to remote laptop Hyprland clipboard"
    if command -q termux-clipboard-get
        termux-clipboard-get | ssh laptop "wl-copy"
        echo "📋 Pushed mobile clipboard to laptop"
    else
        echo "termux-clipboard-get not found (requires Termux:API)"
    end
end

function termux_clipboard_pull --description "Pull remote laptop Hyprland clipboard to local Android clipboard"
    if command -q termux-clipboard-set
        ssh laptop "wl-paste" | termux-clipboard-set
        echo "📋 Pulled laptop clipboard to mobile"
    else
        echo "termux-clipboard-set not found (requires Termux:API)"
    end
end

# Load external aliases
if test -f ~/.config/fish/aliases.fish
    source ~/.config/fish/aliases.fish
end


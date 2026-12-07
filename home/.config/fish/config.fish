source /usr/share/cachyos-fish-config/cachyos-config.fish

# user-local scripts (ssh-profiles etc.)
if not contains -- "$HOME/.local/bin" $PATH
    set -gx PATH "$HOME/.local/bin" $PATH
end

# Android SDK
set -gx ANDROID_HOME "$HOME/Android/Sdk"
set -gx ANDROID_SDK_ROOT $ANDROID_HOME
if not contains -- "$ANDROID_HOME/platform-tools" $PATH
    set -gx PATH "$ANDROID_HOME/platform-tools" $ANDROID_HOME/emulator $PATH
end

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

# fnm Node versions (.nvmrc / .node-version auto-switch)
if command -q fnm
    fnm env --use-on-cd --shell fish | source
end

# direnv per-directory env (.envrc auto-allow)
if command -q direnv
    direnv hook fish | source
end

# Local secrets (not in dotfiles) - see ~/.config/fish/private.fish
if test -f ~/.config/fish/private.fish
    source ~/.config/fish/private.fish
end

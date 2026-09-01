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

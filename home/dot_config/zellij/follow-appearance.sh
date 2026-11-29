# Set the Zellij theme of this session to the macOS appearance: theme_light or
# theme_dark in config.kdl. Nothing runs this script automatically. Run it in a
# Zellij pane, where ZELLIJ_SESSION_NAME is set.
#
# The Zellij terminal does not read the macOS appearance, and Zellij asks the
# Terminal for its appearance only when a client starts. This script covers
# both gaps. Zellij ignores a change to the mode that the session already has.
#
# On Linux, the script does nothing: Zellij reads the appearance from the
# Terminal.
[ "$(uname -s)" = Darwin ] || exit 0
if defaults read -g AppleInterfaceStyle 2>/dev/null | grep -q Dark; then
    zellij action set-dark-theme >/dev/null 2>&1
else
    zellij action set-light-theme >/dev/null 2>&1
fi
exit 0

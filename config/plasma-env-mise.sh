#!/bin/sh
# Put mise shims on the Plasma session PATH so apps started outside an
# interactive shell (app launcher, .desktop files, KRunner) find mise tools
# such as alacritty. Interactive bash uses `mise activate` from ~/.bashrc.
case ":$PATH:" in
    *":$HOME/.local/share/mise/shims:"*) ;;
    *) export PATH="$HOME/.local/share/mise/shims:$PATH" ;;
esac

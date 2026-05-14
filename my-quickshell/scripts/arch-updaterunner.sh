#!/usr/bin/env bash

omarchy-launch-or-focus-tui 'sudo pacman -Syu'
exec '/home/admin/.config/my-quickshell/scripts/arch-check-updates.sh'
exit 0
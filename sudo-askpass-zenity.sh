#!/usr/bin/env bash
# SUDO_ASKPASS helper: pops a zenity password dialog for sudo -A
# Usage: export SUDO_ASKPASS=/path/to/this/script; sudo -A <cmd>

set -euo pipefail

exec zenity --password \
    --title="sudo Authentication" \
    --text="Enter your sudo password:" \
    --width=350

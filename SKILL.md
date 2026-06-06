---
name: sudo-askpass-zenity
description: Spawn a GTK password dialog (via zenity) and ask user to input sudo password externally to bypass inadequate TUI support in AI harnesses.
---

# sudo-askpass-zenity — GUI sudo auth

`sudo` normally requires a TTY to prompt for a password. This helper bridges the gap by using `zenity --password` to show a graphical password dialog, which works from cron jobs, scripts, or any headless/TUI-less context.

## Usage

```bash
export SUDO_ASKPASS="/path/to/sudo-askpass-zenity.sh"
sudo -A <command>
```

## How it works

- Set the `SUDO_ASKPASS` environment variable to point at the helper script.
- Use `sudo -A` instead of plain `sudo`.
- The helper runs `zenity --password`, which pops a dialog and prints the password to stdout.
- If the user cancels, zenity exits with code 1 and sudo fails gracefully.

## Requirements

- `zenity` installed (`sudo pacman -S zenity` on Arch, `sudo apt install zenity` on Debian/Ubuntu)
- A running X/Wayland session (for the dialog to appear)

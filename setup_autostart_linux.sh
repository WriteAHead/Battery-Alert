#!/bin/bash
# Battery Alert - Linux Auto-Start Setup
# Works on Ubuntu, Mint, Fedora, and most distros with systemd.

SCRIPT_PATH="$(cd "$(dirname "$0")" && pwd)/battery_alert.py"
PYTHON_PATH=$(which python3)
SERVICE_FILE="$HOME/.config/systemd/user/battery-alert.service"

mkdir -p "$HOME/.config/systemd/user"

# Write systemd user service
cat > "$SERVICE_FILE" <<SERVICE
[Unit]
Description=Battery Alert - Low Battery Notifier
After=graphical-session.target

[Service]
Type=simple
ExecStart=$PYTHON_PATH $SCRIPT_PATH
Restart=always
RestartSec=10
Environment=DISPLAY=:0

[Install]
WantedBy=default.target
SERVICE

# Enable and start it
systemctl --user daemon-reload
systemctl --user enable battery-alert.service
systemctl --user start battery-alert.service

echo ""
echo " Done! Battery Alert is running and will auto-start on every login."
echo ""
echo " Useful commands:"
echo "   Check status  : systemctl --user status battery-alert"
echo "   Stop it       : systemctl --user stop battery-alert"
echo "   Remove it     : systemctl --user disable battery-alert"
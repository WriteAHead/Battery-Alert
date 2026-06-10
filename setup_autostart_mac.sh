#!/bin/bash
# Battery Alert - macOS Auto-Start Setup
# Run this once. Uses launchd (Apple's official background service system).

SCRIPT_PATH="$(cd "$(dirname "$0")" && pwd)/battery_alert.py"
PYTHON_PATH=$(which python3)
PLIST="$HOME/Library/LaunchAgents/com.batteryalert.plist"

# Write the launchd plist file
cat > "$PLIST" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"
  "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.batteryalert</string>
    <key>ProgramArguments</key>
    <array>
        <string>$PYTHON_PATH</string>
        <string>$SCRIPT_PATH</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>StandardOutPath</key>
    <string>/tmp/battery_alert.log</string>
    <key>StandardErrorPath</key>
    <string>/tmp/battery_alert_error.log</string>
</dict>
</plist>
PLIST

# Load it immediately
launchctl load "$PLIST"

echo ""
echo " Done! Battery Alert is now running and will auto-start on every login."
echo " It runs fully in the background using macOS launchd."
echo ""
echo " To stop and remove:"
echo "   launchctl unload $PLIST"
echo "   rm $PLIST"
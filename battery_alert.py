"""
Battery Alert Script
--------------------
Alerts you when battery falls below 12% and keeps reminding every 1% drop.
No alerts if the laptop is plugged in.
Designed to run silently in the background on startup.
"""

import time
import platform
import psutil
import sys
import os

SYSTEM = platform.system()  # 'Windows', 'Darwin' (macOS), or 'Linux'

# Wait a bit at startup so the desktop environment loads before we send notifications
STARTUP_DELAY = 15  # seconds


def send_notification(title: str, message: str) -> None:
    """Send a desktop notification based on the OS."""
    if SYSTEM == "Windows":
        try:
            from plyer import notification
            notification.notify(
                title=title,
                message=message,
                app_name="Battery Alert",
                timeout=10,
            )
        except ImportError:
            pass  # Silent fail when running in background

    elif SYSTEM == "Darwin":  # macOS
        import subprocess
        subprocess.run(
            ["osascript", "-e", f'display notification "{message}" with title "{title}"'],
            check=False,
        )

    elif SYSTEM == "Linux":
        import subprocess
        # DBUS address is needed when running via cron/autostart
        dbus = os.environ.get("DBUS_SESSION_BUS_ADDRESS")
        if not dbus:
            # Try to find it automatically
            try:
                import glob
                uid = os.getuid()
                dbus_files = glob.glob(f"/run/user/{uid}/bus")
                if dbus_files:
                    os.environ["DBUS_SESSION_BUS_ADDRESS"] = f"unix:path={dbus_files[0]}"
            except Exception:
                pass
        subprocess.run(
            ["notify-send", title, message, "--urgency=critical"],
            check=False,
        )


def get_battery():
    """Return battery info. Returns None if no battery found (desktop PC)."""
    return psutil.sensors_battery()


def main():
    # Small delay so desktop notifications work right after boot
    time.sleep(STARTUP_DELAY)

    last_alerted_percent = None

    while True:
        try:
            battery = get_battery()

            if battery is None:
                # No battery = desktop PC, nothing to do, check again in 5 min
                time.sleep(300)
                continue

            percent = int(battery.percent)
            plugged = battery.power_plugged

            if plugged:
                # Plugged in → reset so alerts fire fresh after unplug
                last_alerted_percent = None
            else:
                if percent < 12:
                    if last_alerted_percent is None or percent < last_alerted_percent:
                        title = "⚠️ Low Battery Warning!"
                        message = f"Battery at {percent}%. Plug in your charger now!"
                        send_notification(title, message)
                        last_alerted_percent = percent

        except Exception:
            pass  # Never crash — keep running silently

        time.sleep(30)  # Check every 30 seconds (very lightweight)


if __name__ == "__main__":
    main()
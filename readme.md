# 🔋 Battery Alert — Day 1

Never let your laptop die again.

This script watches your battery silently in the background and sends a **desktop notification** the moment it drops below **12%**. It keeps reminding you at every 1% drop (11%, 10%, 9% ...) until you plug in. Once plugged in — complete silence.

**It starts automatically when your laptop boots. You never have to run it manually.**

---

## 📁 Project Structure

```
battery-alert/
├── battery_alert.py             ← main script
├── setup_autostart_windows.bat  ← auto-start setup for Windows
├── setup_autostart_mac.sh       ← auto-start setup for macOS
├── setup_autostart_linux.sh     ← auto-start setup for Linux
└── README.md
```

---

## 📦 Step 1 — Install Dependencies

Open your terminal and run:

```bash
pip install psutil
```

**Windows only** — also run:
```bash
pip install plyer
```

> macOS and Linux use built-in notification systems. No extra install needed.

---

## ⚙️ Step 2 — Set Up Auto-Start (Run Once)

Pick your OS and follow the steps. After this, the script starts itself every time you open your laptop — no manual effort ever again.

---

### 🪟 Windows

1. Double-click `setup_autostart_windows.bat`
2. Done. The script now runs silently in the background on every boot.

> It uses `pythonw` so **no black terminal window** appears at all.

To remove auto-start:
- Go to `C:\Users\YourName\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup`
- Delete `battery_alert.vbs`

---

### 🍎 macOS

Open Terminal, navigate to the folder, and run:

```bash
bash setup_autostart_mac.sh
```

Done. It uses Apple's **launchd** system (same thing macOS uses for its own background services).

To remove:
```bash
launchctl unload ~/Library/LaunchAgents/com.batteryalert.plist
rm ~/Library/LaunchAgents/com.batteryalert.plist
```

---

### 🐧 Linux (Ubuntu / Mint / Fedora and most distros)

Open Terminal, navigate to the folder, and run:

```bash
bash setup_autostart_linux.sh
```

Done. It registers a **systemd user service** that starts on login.

Useful commands after setup:
```bash
systemctl --user status battery-alert   # check if it's running
systemctl --user stop battery-alert     # stop it
systemctl --user disable battery-alert  # remove from auto-start
```

---

## 💡 How It Works

| Situation | What happens |
|---|---|
| Battery drops below 12% | Desktop notification appears |
| Battery drops another 1% | Another notification |
| Laptop is plugged in | Zero notifications |
| Laptop unplugged again | Alerts resume if still below 12% |
| Laptop reboots | Script starts itself automatically |

**Resource usage:** checks every 30 seconds — uses less than 0.1% CPU and ~10MB RAM. Completely invisible.

---

## 🔧 Want to Change the Alert Threshold?

Open `battery_alert.py` and find:

```python
if percent < 12:
```

Change `12` to any number you want. Example — alert from 20%:

```python
if percent < 20:
```

---

## 🚀 Running Manually (Optional)

If you just want to test it without auto-start:

```bash
python battery_alert.py
```

Press `Ctrl + C` to stop.

---

Made with ☕ and Python — Part of the Daily Python Project series.
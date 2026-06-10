@echo off
:: Battery Alert - Windows Auto-Start Setup
:: Run this once and the script will start automatically on every boot.

set SCRIPT_DIR=%~dp0
set PYTHON_SCRIPT=%SCRIPT_DIR%battery_alert.py
set STARTUP_FOLDER=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup
set VBS_FILE=%STARTUP_FOLDER%\battery_alert.vbs

:: Create a .vbs launcher so the script runs silently (no black terminal window)
echo Set WshShell = CreateObject("WScript.Shell") > "%VBS_FILE%"
echo WshShell.Run "pythonw ""%PYTHON_SCRIPT%""", 0, False >> "%VBS_FILE%"

echo.
echo  Done! Battery Alert will now start automatically on every boot.
echo  No terminal window will appear - it runs fully in the background.
echo.
echo  To remove auto-start, delete this file:
echo  %VBS_FILE%
echo.
pause
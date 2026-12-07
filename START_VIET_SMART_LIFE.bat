@echo off
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (
  start "VIET SMART LIFE Server" /min py -3 server.py
) else (
  where python >nul 2>nul
  if errorlevel 1 (
    echo May tinh chua cai Python. Hay cai Python 3 roi mo lai file nay.
    pause
    exit /b 1
  )
  start "VIET SMART LIFE Server" /min python server.py
)
timeout /t 2 /nobreak >nul
start "" "http://127.0.0.1:8765/index.html"
echo VIET SMART LIFE dang chay. Co the dong cua so nay.
exit /b 0

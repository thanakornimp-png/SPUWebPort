@echo off
:: Batch script to map thanakorn.imp to 127.0.0.1 in Windows hosts file
echo ========================================================
echo Setting up local domain: thanakorn.imp
echo ========================================================

:: Check for administrative privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] Please right-click this file and select "Run as administrator"
    echo [!] กรุณาคลิกขวาที่ไฟล์นี้แล้วเลือก "Run as administrator"
    pause
    exit /b 1
)

set HOSTS_PATH=%WINDIR%\System32\drivers\etc\hosts

:: Check if already exists
findstr /i "thanakorn.imp" "%HOSTS_PATH%" >nul
if %errorLevel% equ 0 (
    echo [OK] thanakorn.imp is already registered in hosts file!
) else (
    echo. >> "%HOSTS_PATH%"
    echo 127.0.0.1 thanakorn.imp >> "%HOSTS_PATH%"
    echo [OK] Added: 127.0.0.1 thanakorn.imp to hosts file successfully!
)

echo.
echo ========================================================
echo You can now access your portfolio at:
echo http://thanakorn.imp:8080
echo ========================================================
pause

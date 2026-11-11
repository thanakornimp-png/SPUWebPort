@echo off
title SPU Web Portfolio - Thanakorn Impheng
echo ========================================================
echo   🚀 กำลังเปิดเซิร์ฟเวอร์ SPU Web Portfolio...
echo   URL: http://localhost:8080
echo ========================================================
echo.
:: เปิดเบราว์เซอร์อัตโนมัติ
start "" "http://localhost:8080"

:: รันเซิร์ฟเวอร์
python -m http.server 8080

@echo off
chcp 65001 >nul
echo ========================================================
echo   🚀 Cloudflare Pages & D1 Database Deployment Tool
echo   Portfolio: นายธนากร อิ่มเพ็ง (Thanakorn Impheng)
echo ========================================================
echo.

:: 1. Check Node.js
where npx >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] ไม่พบ Node.js หรือ npx บนเครื่องของคุณ
    echo [!] กรุณาดาวน์โหลดและติดตั้ง Node.js LTS จาก https://nodejs.org
    echo.
    echo หรือคุณสามารถ Upload ผ่านหน้าเว็บ Cloudflare Dashboard ได้โดยตรง
    echo โดยทำตามขั้นตอนใน README.md
    pause
    exit /b 1
)

echo [1/4] เข้าสู่ระบบ Cloudflare...
call npx wrangler login

echo.
echo [2/4] กำลังสร้าง D1 Database (spu-portfolio-db)...
call npx wrangler d1 create spu-portfolio-db

echo.
echo [3/4] ทำการสร้าง Tables และนำเข้าข้อมูลเริ่มต้น (Seed Data)...
call npx wrangler d1 execute spu-portfolio-db --file=./schema.sql --yes

echo.
echo [4/4] กำลัง Deploy เว็บไซต์ขึ้น Cloudflare Pages (thanakorn-imp)...
call npx wrangler pages deploy . --project-name=thanakorn-imp

echo.
echo ========================================================
echo   🎉 สำเร็จ! เว็บไซต์ของคุณออนไลน์แล้วที่:
echo   https://thanakorn-imp.pages.dev
echo ========================================================
pause

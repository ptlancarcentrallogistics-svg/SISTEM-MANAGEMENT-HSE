@echo off
REM HSE Core System - Setup Script for Windows

echo ================================
echo 🛡️ HSE Core System - Setup
echo ================================
echo.

REM Check Node.js
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Node.js not found!
    echo 📥 Please install Node.js from https://nodejs.org
    pause
    exit /b 1
)

echo ✅ Node.js %NODE_VERSION%
for /f "tokens=*" %%i in ('node -v') do echo Node.js %%i installed
for /f "tokens=*" %%i in ('npm -v') do echo npm %%i installed
echo.

REM Install dependencies
echo 📦 Installing dependencies...
call npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install dependencies
    pause
    exit /b 1
)
echo ✅ Dependencies installed
echo.

REM Create .env file if not exists
if not exist .env.local (
    echo 📝 Creating .env.local...
    copy .env.example .env.local
    echo ⚠️ IMPORTANT: Update .env.local dengan Firebase credentials Anda!
    echo.
)

REM Create necessary directories
echo 📁 Creating directories...
if not exist docs mkdir docs
if not exist scripts mkdir scripts
echo ✅ Directories created
echo.

REM Show next steps
echo ================================
echo ✨ Setup Complete!
echo ================================
echo.
echo 📝 Next Steps:
echo.
echo 1️⃣ Configure Firebase:
echo    - Edit .env.local with Firebase credentials
echo    - Or edit index.html line ~87
echo.
echo 2️⃣ Start Development Server:
echo    npm start
echo.
echo 3️⃣ Open Browser:
echo    http://localhost:8000
echo.
echo 📖 Documentation:
echo    - Setup Guide: SETUP.md
echo    - API Docs: docs\API.md
echo    - Database Schema: docs\FIRESTORE_SCHEMA.md
echo.
echo 🚀 Production Deployment:
echo    - Firebase: firebase deploy --only hosting
echo    - Docker: docker-compose up -d
echo    - Vercel: vercel --prod
echo.
echo Happy coding! 🎉
echo.
pause

@echo off
REM MediCare Auto-Startup Script for Windows
setlocal enabledelayedexpansion

cls
echo ==================================================
echo MediCare System - Auto Startup
echo ==================================================
echo.

REM Set colors using Windows 10+ VT100 support
for /F %%a in ('echo prompt $H ^| cmd') do set "BS=%%a"

REM Check if MongoDB is running
echo [1/5] Checking MongoDB...
tasklist | find /i "mongod" >nul
if errorlevel 1 (
    echo ⚠️  MongoDB not running - starting Docker container...
    docker run -d --name medicare-mongo -p 27017:27017 mongo:7.0 >nul 2>&1
    timeout /t 3 /nobreak
) else (
    echo ✅ MongoDB is running
)

REM Check and install ML dependencies
echo [2/5] Setting up Python ML Service...
cd "src\ml-service"
if not exist ".venv" (
    echo Creating Python virtual environment...
    python -m venv .venv
)
call .venv\Scripts\activate.bat
pip install -q -r requirements.txt >nul 2>&1
echo ✅ Python ready
cd ..\..

REM Start ML Service
echo [3/5] Starting ML Service on port 5001...
cd "src\ml-service"
set MONGO_URI=mongodb://localhost:27017/medicare
start "MediCare ML Service" python app.py
echo ✅ ML Service started
timeout /t 2 /nobreak
cd ..\..

REM Start Backend
echo [4/5] Starting Backend Server on port 5000...
cd "src\backend"
start "MediCare Backend" cmd /k npm run dev
echo ✅ Backend started
timeout /t 2 /nobreak
cd ..\..

REM Start Frontend
echo [5/5] Starting Frontend on port 5173...
start "MediCare Frontend" cmd /k npm run dev

echo.
echo ==================================================
echo ALL SERVICES STARTING...
echo ==================================================
echo.
echo 📱 Frontend:     http://localhost:5173
echo 🔧 Backend:      http://localhost:5000
echo 🧠 ML Service:   http://localhost:5001
echo 📊 MongoDB:      localhost:27017
echo.
echo Default Login Credentials:
echo   Email: admin@medicare.edu
echo   Password: admin123
echo.
echo ==================================================
pause

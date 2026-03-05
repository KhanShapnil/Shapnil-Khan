@echo off
REM MediCare System Health Check
REM Run this to verify everything is installed and configured

setlocal enabledelayedexpansion

cls
echo ==========================================
echo MediCare System - Health Check
echo ==========================================
echo.

color 0A
set checks_passed=0
set checks_failed=0

REM ==========================================
REM Check 1: Node.js
REM ==========================================
echo [CHECK 1] Node.js Installation...
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ FAILED: Node.js not found
    echo   → Download from https://nodejs.org
    set /a checks_failed+=1
) else (
    for /f "tokens=*" %%a in ('node --version') do (
        echo ✅ PASSED: %%a
    )
    set /a checks_passed+=1
)
echo.

REM ==========================================
REM Check 2: Python
REM ==========================================
echo [CHECK 2] Python Installation...
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ FAILED: Python not found
    echo   → Download from https://www.python.org
    set /a checks_failed+=1
) else (
    for /f "tokens=*" %%a in ('python --version') do (
        echo ✅ PASSED: %%a
    )
    set /a checks_passed+=1
)
echo.

REM ==========================================
REM Check 3: NPM
REM ==========================================
echo [CHECK 3] NPM Package Manager...
npm --version >nul 2>&1
if errorlevel 1 (
    echo ❌ FAILED: NPM not found
    set /a checks_failed+=1
) else (
    for /f "tokens=*" %%a in ('npm --version') do (
        echo ✅ PASSED: %%a
    )
    set /a checks_passed+=1
)
echo.

REM ==========================================
REM Check 4: Frontend node_modules
REM ==========================================
echo [CHECK 4] Frontend Dependencies...
if exist "node_modules" (
    echo ✅ PASSED: Frontend dependencies installed
    set /a checks_passed+=1
) else (
    echo ❌ FAILED: Run 'npm install' in project root
    set /a checks_failed+=1
)
echo.

REM ==========================================
REM Check 5: Backend node_modules
REM ==========================================
echo [CHECK 5] Backend Dependencies...
if exist "src\backend\node_modules" (
    echo ✅ PASSED: Backend dependencies installed
    set /a checks_passed+=1
) else (
    echo ❌ FAILED: Run 'npm install' in src\backend
    set /a checks_failed+=1
)
echo.

REM ==========================================
REM Check 6: Python Venv
REM ==========================================
echo [CHECK 6] Python Virtual Environment...
if exist "src\ml-service\.venv" (
    echo ✅ PASSED: Python venv exists
    set /a checks_passed+=1
) else (
    echo ❌ FAILED: Create with: python -m venv src\ml-service\.venv
    set /a checks_failed+=1
)
echo.

REM ==========================================
REM Check 7: Backend .env
REM ==========================================
echo [CHECK 7] Backend Configuration...
if exist "src\backend\.env" (
    echo ✅ PASSED: .env file exists
    findstr /i "MONGO_URI" "src\backend\.env" >nul 2>&1
    if errorlevel 1 (
        echo ⚠️  WARNING: MONGO_URI not found in .env
        set /a checks_failed+=1
    ) else (
        echo ✅ PASSED: MONGO_URI is configured
        set /a checks_passed+=1
    )
) else (
    echo ❌ FAILED: Create src\backend\.env file
    set /a checks_failed+=1
)
echo.

REM ==========================================
REM Check 8: ML Service Files
REM ==========================================
echo [CHECK 8] ML Service Files...
if exist "src\ml-service\app.py" (
    echo ✅ PASSED: app.py exists
) else (
    echo ❌ FAILED: app.py not found
    set /a checks_failed+=1
    goto Results
)

if exist "src\ml-service\diseases.csv" (
    echo ✅ PASSED: diseases.csv exists
    set /a checks_passed+=1
) else (
    echo ❌ FAILED: diseases.csv not found
    set /a checks_failed+=1
)
echo.

REM ==========================================
REM Check 9: Python Syntax
REM ==========================================
echo [CHECK 9] Python Code Syntax...
cd src\ml-service
python -m py_compile app.py >nul 2>&1
if errorlevel 1 (
    echo ❌ FAILED: Python syntax error in app.py
    echo   Run: python -m py_compile app.py  (for details)
    set /a checks_failed+=1
) else (
    echo ✅ PASSED: Python syntax is valid
    set /a checks_passed+=1
)
cd ..\..
echo.

REM ==========================================
REM Results
REM ==========================================
:Results
echo ==========================================
echo RESULTS
echo ==========================================
color 0F
echo.
echo Checks Passed: %checks_passed%
echo Checks Failed: %checks_failed%
echo.

if %checks_failed% equ 0 (
    color 0A
    echo ✅ ALL CHECKS PASSED!
    echo.
    echo You're ready to start the services:
    echo.
    echo 1. Read: QUICKSTART.md
    echo 2. Setup MongoDB Atlas: MONGODB_ATLAS_SETUP.md
    echo 3. Follow: STEP_BY_STEP.md
    echo.
    echo Then run 3 terminals:
    echo   Terminal 1: cd src\ml-service && .\.venv\Scripts\activate && python app.py
    echo   Terminal 2: cd src\backend && npm run dev
    echo   Terminal 3: npm run dev
    echo.
    echo Then open: http://localhost:5173
    echo.
) else (
    color 0C
    echo ❌ SOME CHECKS FAILED
    echo.
    echo Please fix the failures above, then run this again.
    echo.
)

color 0F
echo ==========================================
pause

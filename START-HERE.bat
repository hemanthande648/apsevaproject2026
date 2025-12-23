@echo off
title AP Seva Portal - Complete Setup & Start
color 0A
cls
echo ============================================================
echo          AP SEVA PORTAL - COMPLETE SETUP
echo ============================================================
echo.

REM Set the project root directory
cd /d "%~dp0"

REM Check Python
echo [CHECK] Verifying Python installation...
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is not installed or not in PATH
    echo Please install Python 3.8+ from python.org
    pause
    exit /b 1
)
python --version
echo [OK] Python found!
echo.

REM Check Node.js
echo [CHECK] Verifying Node.js installation...
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js is not installed or not in PATH
    echo Please install Node.js 16+ from nodejs.org
    pause
    exit /b 1
)
node --version
echo [OK] Node.js found!
echo.

REM Install Backend Dependencies
echo ============================================================
echo [STEP 1/4] Setting up Backend...
echo ============================================================
cd backend

REM Create virtual environment if it doesn't exist
if not exist "venv" (
    echo Creating Python virtual environment...
    python -m venv venv
    if errorlevel 1 (
        echo [ERROR] Failed to create virtual environment
        pause
        exit /b 1
    )
)

REM Activate virtual environment and install dependencies
echo Activating virtual environment...
call venv\Scripts\activate.bat
echo Installing backend dependencies...
pip install --quiet --upgrade pip
pip install --quiet -r requirements.txt
if errorlevel 1 (
    echo [ERROR] Failed to install backend dependencies
    echo Trying without quiet mode...
    pip install -r requirements.txt
    if errorlevel 1 (
        pause
        exit /b 1
    )
)
echo [OK] Backend dependencies installed!
echo.

REM Install Frontend Dependencies
echo ============================================================
echo [STEP 2/4] Setting up Frontend...
echo ============================================================
cd ..\frontend

if not exist "node_modules" (
    echo Installing frontend dependencies (this may take 2-3 minutes)...
    call npm install
    if errorlevel 1 (
        echo [ERROR] Failed to install frontend dependencies
        pause
        exit /b 1
    )
) else (
    echo Frontend dependencies already installed!
)
echo [OK] Frontend dependencies ready!
echo.

REM Start Backend Server
echo ============================================================
echo [STEP 3/4] Starting Backend Server...
echo ============================================================
cd ..\backend
echo Starting FastAPI server on http://localhost:8000
start "AP Seva Backend" cmd /k "title AP Seva Backend && cd /d %~dp0backend && venv\Scripts\activate.bat && python -m uvicorn main:app --reload --port 8000"
timeout /t 5 /nobreak >nul
echo [OK] Backend server started in new window!
echo.

REM Start Frontend Server
echo ============================================================
echo [STEP 4/4] Starting Frontend Server...
echo ============================================================
cd ..\frontend
echo Starting React development server on http://localhost:3000
start "AP Seva Frontend" cmd /k "title AP Seva Frontend && cd /d %~dp0frontend && npm run dev"
timeout /t 10 /nobreak >nul
echo [OK] Frontend server starting in new window!
echo.

REM Open Browser
echo ============================================================
echo          SETUP COMPLETE!
echo ============================================================
echo.
echo Backend API:  http://localhost:8000
echo Frontend:    http://localhost:3000
echo.
echo Opening website in browser...
timeout /t 2 /nobreak >nul
start http://localhost:3000
echo.
echo ============================================================
echo   Both servers are running in separate windows.
echo   The website should open automatically in your browser.
echo.
echo   To stop servers: Close the backend and frontend windows.
echo ============================================================
echo.
pause



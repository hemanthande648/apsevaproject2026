@echo off
title AP Seva Portal - Server
color 0A
echo ========================================
echo   AP Seva Portal - Starting Servers
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    pause
    exit /b 1
)

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js is not installed or not in PATH
    pause
    exit /b 1
)

echo [1/4] Installing Backend Dependencies...
cd backend
if not exist "venv" (
    echo Creating virtual environment...
    python -m venv venv
)
call venv\Scripts\activate.bat
pip install -q -r requirements.txt
if errorlevel 1 (
    echo ERROR: Failed to install backend dependencies
    pause
    exit /b 1
)
echo Backend dependencies installed!
echo.

echo [2/4] Installing Frontend Dependencies...
cd ..\frontend
if not exist "node_modules" (
    echo Installing npm packages (this may take a minute)...
    call npm install
    if errorlevel 1 (
        echo ERROR: Failed to install frontend dependencies
        pause
        exit /b 1
    )
) else (
    echo Frontend dependencies already installed!
)
echo.

echo [3/4] Starting Backend Server on port 8000...
cd ..\backend
start "AP Seva Backend" cmd /k "venv\Scripts\activate.bat && python -m uvicorn main:app --reload --port 8000"
timeout /t 5 /nobreak >nul
echo Backend server started!
echo.

echo [4/4] Starting Frontend Server on port 3000...
cd ..\frontend
start "AP Seva Frontend" cmd /k "npm run dev"
timeout /t 8 /nobreak >nul
echo Frontend server starting...
echo.

echo ========================================
echo   Servers Started Successfully!
echo ========================================
echo.
echo Backend API: http://localhost:8000
echo Frontend: http://localhost:3000
echo.
echo Opening browser in 3 seconds...
timeout /t 3 /nobreak >nul
start http://localhost:3000
echo.
echo Both servers are running in separate windows.
echo Close those windows to stop the servers.
echo.
pause



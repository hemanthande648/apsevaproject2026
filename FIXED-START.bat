@echo off
title AP Seva Portal
color 0A
cls

cd /d "%~dp0"

echo ============================================================
echo          AP SEVA PORTAL - QUICK START
echo ============================================================
echo.

REM Kill any existing servers on ports 8000 and 3000
echo [1] Checking for existing servers...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":8000"') do (
    taskkill /F /PID %%a >nul 2>&1
)
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":3000"') do (
    taskkill /F /PID %%a >nul 2>&1
)
echo [OK] Ports cleared
echo.

REM Install frontend dependencies if needed
if not exist "frontend\node_modules" (
    echo [2] Installing frontend dependencies (first time only)...
    cd frontend
    call npm install
    if errorlevel 1 (
        echo [ERROR] Failed to install dependencies
        pause
        exit /b 1
    )
    cd ..
    echo [OK] Dependencies installed!
    echo.
) else (
    echo [2] Frontend dependencies already installed
    echo.
)

REM Setup backend virtual environment if needed
cd backend
if not exist "venv" (
    echo [3] Creating backend virtual environment...
    python -m venv venv
    call venv\Scripts\activate.bat
    pip install --quiet -r requirements.txt
    cd ..
    echo [OK] Backend ready!
    echo.
) else (
    cd ..
    echo [3] Backend environment ready
    echo.
)

REM Start Backend
echo [4] Starting Backend Server (http://localhost:8000)...
cd backend
if exist "venv\Scripts\activate.bat" (
    start "AP Seva Backend" cmd /k "title AP Seva Backend && cd /d %~dp0backend && call venv\Scripts\activate.bat && python -m uvicorn main:app --reload --port 8000"
) else (
    start "AP Seva Backend" cmd /k "title AP Seva Backend && cd /d %~dp0backend && python -m uvicorn main:app --reload --port 8000"
)
cd ..
timeout /t 5 /nobreak >nul
echo [OK] Backend started!
echo.

REM Start Frontend
echo [5] Starting Frontend Server (http://localhost:3000)...
cd frontend
start "AP Seva Frontend" cmd /k "title AP Seva Frontend && cd /d %~dp0frontend && npm run dev"
cd ..
timeout /t 10 /nobreak >nul
echo [OK] Frontend starting...
echo.

REM Open Browser
echo [6] Opening website in browser...
timeout /t 2 /nobreak >nul
start http://localhost:3000
echo.

echo ============================================================
echo   SUCCESS! Website is opening in your browser.
echo ============================================================
echo.
echo Backend:  http://localhost:8000
echo Frontend: http://localhost:3000
echo.
echo Both servers are running in separate windows.
echo.
pause


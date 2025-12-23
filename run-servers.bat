@echo off
title AP Seva Portal - Single Window
color 0B
cls
echo ============================================================
echo          AP SEVA PORTAL - STARTING SERVERS
echo ============================================================
echo.

cd /d "%~dp0"

REM Check if dependencies are installed
if not exist "frontend\node_modules" (
    echo [WARNING] Frontend dependencies not installed!
    echo Installing now... (this will take 2-3 minutes)
    cd frontend
    call npm install
    if errorlevel 1 (
        echo [ERROR] Failed to install frontend dependencies
        pause
        exit /b 1
    )
    cd ..
    echo [OK] Frontend dependencies installed!
    echo.
)

REM Check backend dependencies
cd backend
if not exist "venv" (
    echo [WARNING] Backend virtual environment not found!
    echo Creating virtual environment...
    python -m venv venv
    call venv\Scripts\activate.bat
    pip install --quiet -r requirements.txt
    cd ..
) else (
    cd ..
)

echo.
echo ============================================================
echo   Starting Backend Server (Port 8000)...
echo ============================================================
cd backend
start "AP Seva Backend" cmd /k "title AP Seva Backend && cd /d %~dp0backend && if exist venv\Scripts\activate.bat (call venv\Scripts\activate.bat && python -m uvicorn main:app --reload --port 8000) else (python -m uvicorn main:app --reload --port 8000)"
timeout /t 5 /nobreak >nul

echo.
echo ============================================================
echo   Starting Frontend Server (Port 3000)...
echo ============================================================
cd ..\frontend
start "AP Seva Frontend" cmd /k "title AP Seva Frontend && cd /d %~dp0frontend && npm run dev"
timeout /t 10 /nobreak >nul

echo.
echo ============================================================
echo   SERVERS STARTED!
echo ============================================================
echo.
echo Backend:  http://localhost:8000
echo Frontend: http://localhost:3000
echo.
echo Opening browser...
timeout /t 2 /nobreak >nul
start http://localhost:3000
echo.
echo Both servers are running in separate windows.
echo Close those windows to stop the servers.
echo.
pause



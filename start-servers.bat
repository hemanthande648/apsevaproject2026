@echo off
echo ========================================
echo   AP Seva Portal - Starting Servers
echo ========================================
echo.

REM Check if backend venv exists
cd /d %~dp0backend
if exist "venv\Scripts\python.exe" (
    echo Using virtual environment for backend...
    set PYTHON_CMD=venv\Scripts\python.exe
) else (
    echo Using system Python for backend...
    set PYTHON_CMD=python
)

echo.
echo Starting Backend Server on port 8000...
start "AP Seva Backend" cmd /k "cd /d %~dp0backend && %PYTHON_CMD% -m uvicorn main:app --reload --port 8000"
timeout /t 4 /nobreak >nul

echo.
echo Starting Frontend Server on port 3000...
cd /d %~dp0frontend
start "AP Seva Frontend" cmd /k "cd /d %~dp0frontend && npm run dev"
timeout /t 10 /nobreak >nul

echo.
echo ========================================
echo   Servers Starting...
echo ========================================
echo.
echo Backend API: http://localhost:8000
echo Frontend: http://localhost:3000
echo.
echo Waiting for servers to initialize...
timeout /t 5 /nobreak >nul

echo.
echo Opening browser...
start http://localhost:3000

echo.
echo ========================================
echo   IMPORTANT INSTRUCTIONS
echo ========================================
echo.
echo 1. Two command windows should have opened:
echo    - "AP Seva Backend" (port 8000)
echo    - "AP Seva Frontend" (port 3000)
echo.
echo 2. Wait for the frontend to show:
echo    "Local: http://localhost:3000"
echo.
echo 3. If the browser shows an error, wait 10-15 seconds
echo    and refresh the page (F5)
echo.
echo 4. To stop servers: Close both command windows
echo.
echo ========================================
echo.
echo Demo Login Credentials:
echo   Username: officer
echo   Password: admin123
echo.
pause


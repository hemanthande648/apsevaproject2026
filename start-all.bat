@echo off
echo ========================================
echo   AP Seva Portal - Starting Servers
echo ========================================
echo.
echo Starting Backend on port 8000...
start "AP Seva Backend" cmd /k "cd /d %~dp0backend && python -m uvicorn main:app --reload --port 8000"
timeout /t 3 /nobreak >nul
echo.
echo Starting Frontend on port 3000...
echo (Will open in browser automatically)
start "AP Seva Frontend" cmd /k "cd /d %~dp0frontend && npm run dev"
echo.
echo Waiting for servers to start...
timeout /t 8 /nobreak >nul
echo.
echo Opening browser...
start http://localhost:3000
echo.
echo ========================================
echo   Servers Starting...
echo ========================================
echo Backend API: http://localhost:8000
echo Frontend: http://localhost:3000
echo.
echo The website should now be open in your browser!
echo.
echo Flow: Intake ^> Processing ^> Login ^> Dashboard ^> Verification ^> Confirmation
echo.
pause


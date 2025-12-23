@echo off
echo Starting AP Seva Backend Server...
cd /d %~dp0backend
python -m uvicorn main:app --reload --port 8000
pause


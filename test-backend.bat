@echo off
echo Testing Backend Server...
cd backend
python -m uvicorn main:app --reload --port 8000



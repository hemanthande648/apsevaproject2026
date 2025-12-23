@echo off
echo Testing Frontend Server...
cd frontend
if not exist node_modules (
    echo Installing dependencies first...
    npm install
)
npm run dev



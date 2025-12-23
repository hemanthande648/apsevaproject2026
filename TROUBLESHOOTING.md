# Troubleshooting Guide

## Common Issues and Solutions

### Issue: Website Not Opening

**Solution 1: Check if servers are running**
```bash
# Check backend (port 8000)
netstat -ano | findstr ":8000"

# Check frontend (port 3000)
netstat -ano | findstr ":3000"
```

**Solution 2: Run the fixed startup script**
- Double-click `FIXED-START.bat`
- This will:
  - Kill any existing servers
  - Install dependencies if needed
  - Start both servers
  - Open browser automatically

**Solution 3: Manual start**
1. Backend: Open terminal in `backend` folder
   ```bash
   python -m uvicorn main:app --reload --port 8000
   ```

2. Frontend: Open another terminal in `frontend` folder
   ```bash
   npm install  # First time only
   npm run dev
   ```

3. Open browser: Go to `http://localhost:3000`

---

### Issue: "Module not found" or Import Errors

**Backend:**
```bash
cd backend
python -m venv venv
venv\Scripts\activate.bat
pip install -r requirements.txt
```

**Frontend:**
```bash
cd frontend
npm install
```

---

### Issue: Port Already in Use

**Kill processes on ports:**
```bash
# Find process using port 8000
netstat -ano | findstr ":8000"
# Note the PID, then:
taskkill /F /PID <PID_NUMBER>

# Find process using port 3000
netstat -ano | findstr ":3000"
# Note the PID, then:
taskkill /F /PID <PID_NUMBER>
```

Or use the `FIXED-START.bat` script which does this automatically.

---

### Issue: CORS Errors in Browser Console

**Check backend CORS settings:**
- Open `backend/main.py`
- Verify `allow_origins` includes `http://localhost:3000`
- Restart backend server

---

### Issue: Frontend Not Connecting to Backend

**Check:**
1. Backend is running on port 8000
2. Frontend API calls use `http://localhost:8000`
3. No firewall blocking connections
4. Check browser console for errors

---

### Issue: "npm install" Takes Too Long

**Solution:**
- Wait for it to complete (first time can take 5-10 minutes)
- Check internet connection
- Try: `npm install --verbose` to see progress

---

### Issue: Python Virtual Environment Issues

**Recreate virtual environment:**
```bash
cd backend
rmdir /s /q venv
python -m venv venv
venv\Scripts\activate.bat
pip install -r requirements.txt
```

---

## Quick Fix Commands

**Stop all servers:**
```bash
taskkill /F /IM python.exe
taskkill /F /IM node.exe
```

**Reinstall everything:**
```bash
# Backend
cd backend
rmdir /s /q venv
python -m venv venv
venv\Scripts\activate.bat
pip install -r requirements.txt

# Frontend
cd ..\frontend
rmdir /s /q node_modules
npm install
```

---

## Still Having Issues?

1. Check the server windows for error messages
2. Check browser console (F12) for errors
3. Verify Python 3.8+ and Node.js 16+ are installed
4. Make sure you're in the project root directory
5. Try running servers one at a time to isolate the issue

---

## Success Indicators

✅ Backend window shows: `Uvicorn running on http://127.0.0.1:8000`
✅ Frontend window shows: `Local: http://localhost:3000`
✅ Browser opens automatically to `http://localhost:3000`
✅ You see the AP Seva Portal homepage



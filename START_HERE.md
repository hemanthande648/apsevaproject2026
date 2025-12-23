# 🚀 AP Seva Portal - Start Here!

## Quick Start (Easiest Way)

**Just double-click `start-all.bat`** and wait for both servers to start!

The website will automatically open in your browser at `http://localhost:3000`

---

## Complete Flow (6 Pages)

### 1️⃣ Application Intake
- Citizen fills form and uploads document
- **→ Goes to:** AI Processing

### 2️⃣ AI Processing  
- Shows real-time progress (5 seconds)
- **→ Goes to:** Officer Login

### 3️⃣ Officer Login
- **Username:** `officer`
- **Password:** `admin123`
- **→ Goes to:** Dashboard

### 4️⃣ Officer Dashboard
- View all applications
- Click any application to verify
- **→ Goes to:** Verification Page

### 5️⃣ Application Verification
- Compare form data vs AI data
- See mismatches (if any)
- Make decision: Approve/Reject/Resubmit
- **→ Goes to:** Decision Confirmation

### 6️⃣ Decision Confirmation
- Confirms decision was saved
- Auto-redirects to Dashboard (5 seconds)

---

## Manual Setup (If Needed)

### Backend:
```bash
cd backend
pip install -r requirements.txt
python -m uvicorn main:app --reload --port 8000
```

### Frontend:
```bash
cd frontend
npm install
npm run dev
```

---

## Features

✅ **Dynamic Website** - All pages connected with React Router
✅ **Government Style** - Navy Blue & Gold theme
✅ **Real-time Updates** - Live status polling
✅ **File Upload** - Document submission
✅ **AI Processing** - Simulated OCR & NLP
✅ **Mismatch Detection** - Automatic flagging
✅ **Protected Routes** - Login required for officer pages
✅ **Auto-redirects** - Smooth flow between pages

---

## Troubleshooting

**Backend not starting?**
- Make sure Python 3.8+ is installed
- Install: `pip install -r backend/requirements.txt`

**Frontend not starting?**
- Make sure Node.js 16+ is installed  
- Install: `npm install` in frontend folder

**Browser not opening?**
- Manually go to: `http://localhost:3000`

**Port already in use?**
- Close other applications using ports 3000 or 8000

---

## Demo Credentials

**Officer Login:**
- Username: `officer`
- Password: `admin123`

---

## What's Next?

1. Run `start-all.bat`
2. Submit an application on the Intake page
3. Watch it process
4. Login as officer
5. Review and make decisions!

**Enjoy your AP Seva Portal prototype! 🎉**



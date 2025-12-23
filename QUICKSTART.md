# Quick Start Guide

## 🚀 Fastest Way to Run the Application

### Option 1: Use the Batch Scripts (Windows)

1. **Start Everything at Once:**
   - Double-click `start-all.bat`
   - This will start both backend and frontend automatically
   - Wait for both servers to start (about 10-15 seconds)
   - Your browser should open automatically to `http://localhost:3000`

2. **Or Start Separately:**
   - Double-click `start-backend.bat` (starts backend on port 8000)
   - Double-click `start-frontend.bat` (starts frontend on port 3000)

### Option 2: Manual Setup

#### Step 1: Setup Backend

```bash
cd backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
uvicorn main:app --reload --port 8000
```

#### Step 2: Setup Frontend (in a new terminal)

```bash
cd frontend
npm install
npm run dev
```

#### Step 3: Open Browser

Navigate to: `http://localhost:3000`

## 📋 Testing the Application

1. **Submit an Application:**
   - Go to "Application Intake"
   - Enter a name (e.g., "John Doe")
   - Select document type
   - Upload any PDF/image file
   - Click "Submit Application"

2. **Watch Processing:**
   - You'll be redirected to the Processing page
   - Watch the progress bar and status updates
   - Processing takes ~5 seconds

3. **Verify Application:**
   - After processing, you'll see the Verification page
   - Compare form data vs AI-extracted data
   - If there's a mismatch, you'll see a warning
   - Make a decision (Approve/Reject/Resubmit)

4. **View Dashboard:**
   - Click "Officer Dashboard" in the navigation
   - See all applications and their statuses
   - Click any application to view details

## 🔧 Troubleshooting

**Backend not starting?**
- Make sure Python 3.8+ is installed
- Check if port 8000 is available
- Install dependencies: `pip install -r backend/requirements.txt`

**Frontend not starting?**
- Make sure Node.js 16+ is installed
- Check if port 3000 is available
- Install dependencies: `npm install` in the frontend folder

**CORS errors?**
- Make sure backend is running on port 8000
- Make sure frontend is running on port 3000
- Check browser console for specific errors

**File upload not working?**
- Make sure the `backend/uploads` folder exists
- Check file size (should be under 10MB)
- Try a different file format (PDF, JPG, PNG)

## 📝 Notes

- The AI processing is simulated (5-second delay)
- Mismatches are randomly generated for demonstration (~30% chance)
- All data is stored in-memory (resets when backend restarts)
- For production, replace with a real database

## 🎨 Features Demonstrated

✅ File upload with form data
✅ Real-time status polling
✅ AI/OCR simulation
✅ Mismatch detection
✅ Government-style UI
✅ Officer decision workflow
✅ Dashboard with statistics

Enjoy testing the AP Seva Portal prototype! 🎉



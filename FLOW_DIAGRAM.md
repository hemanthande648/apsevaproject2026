# AP Seva Portal - Complete Flow Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                    APPLICATION FLOW                          │
└─────────────────────────────────────────────────────────────┘

1. APPLICATION INTAKE PAGE
   ├─ Citizen fills form (name, document type, description)
   ├─ Uploads document (PDF, JPG, PNG)
   ├─ Clicks "Submit Application"
   └─→ POST /apply → Receives app_id
       │
       ↓
       
2. AI PROCESSING PAGE
   ├─ Shows real-time progress (0% → 100%)
   ├─ Displays processing steps:
   │   ├─ Document Upload ✓
   │   ├─ OCR Extraction ⚙️
   │   ├─ AI Analysis ⚙️
   │   └─ Verification Ready ✓
   ├─ Simulates 5-second processing
   ├─ Detects mismatches (if any)
   └─→ Auto-redirects to Login (after 2 seconds)
       │
       ↓
       
3. OFFICER LOGIN PAGE
   ├─ Officer enters credentials
   │   ├─ Username: officer
   │   └─ Password: admin123
   ├─ Clicks "Login"
   └─→ Validates credentials → Stores login state
       │
       ↓
       
4. OFFICER DASHBOARD
   ├─ Shows statistics:
   │   ├─ Total Applications
   │   ├─ Pending
   │   ├─ Processing
   │   ├─ Completed
   │   └─ Flagged for Review
   ├─ Lists all applications with:
   │   ├─ Application ID
   │   ├─ Citizen Name
   │   ├─ Document Type
   │   ├─ Status Badge
   │   └─ Mismatch Indicator (if flagged)
   ├─ Auto-refreshes every 5 seconds
   └─→ Click application → Opens Verification Page
       │
       ↓
       
5. APPLICATION VERIFICATION PAGE
   ├─ Left Panel: Form Data
   │   ├─ Citizen Name (from form)
   │   ├─ Document Type
   │   └─ Description
   │
   ├─ Right Panel: AI Extracted Data
   │   ├─ Extracted Name (from OCR)
   │   ├─ Document Type (detected)
   │   ├─ Confidence Score
   │   └─ OCR Text
   │
   ├─ Mismatch Warning (if name doesn't match)
   │   └─ ⚠️ High-contrast alert box
   │
   ├─ AI Metadata Section
   │   ├─ Processing Status
   │   ├─ Processing Time
   │   └─ Processed At timestamp
   │
   └─→ Officer Decision:
       ├─ ✓ Approve → Records decision
       ├─ ↻ Resubmit → Records decision
       └─ ✗ Reject → Records decision
           │
           ↓
           
6. DECISION CONFIRMATION PAGE
   ├─ Shows confirmation icon (✓/✗/↻)
   ├─ Displays decision summary:
   │   ├─ Application ID
   │   ├─ Decision Type
   │   └─ Status: Recorded
   ├─ Countdown timer (5 seconds)
   └─→ Auto-redirects to Dashboard
       │
       ↓
       
   BACK TO DASHBOARD (Loop continues)
```

## Key Features

### 🔄 Real-time Updates
- Processing page polls status every 1 second
- Dashboard refreshes every 5 seconds
- All status changes are live

### 🔒 Authentication
- Protected routes (Dashboard, Verification, Confirmation)
- Login state stored in localStorage
- Auto-redirect if not logged in

### ⚠️ Mismatch Detection
- Compares form name vs OCR-extracted name
- High-contrast warning alerts
- 30% chance of mismatch (for demo)

### 📊 Government-Style UI
- Navy Blue (#003366) primary color
- Gold accents (#FF8C00)
- Official header with emblem
- Clean, professional design

## API Endpoints Used

1. `POST /apply` - Submit application
2. `GET /status/{app_id}` - Check processing status
3. `GET /applications` - Get all applications
4. `GET /details/{app_id}` - Get application details
5. `POST /applications/{app_id}/decision` - Submit decision

## Technology Stack

- **Frontend:** React 18, React Router, Axios, Vite
- **Backend:** FastAPI, Python, Pydantic
- **Styling:** CSS3 with Government theme
- **Storage:** In-memory (replace with database in production)



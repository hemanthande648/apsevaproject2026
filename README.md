# AP Seva Portal - AI-Powered Application Processing System

A dynamic web application prototype for the Andhra Pradesh Seva Portal with AI-powered document verification and processing.

## Features

- **Application Intake**: Citizens can submit applications with supporting documents
- **AI Processing**: Simulated OCR and NLP processing with real-time status updates
- **Verification Dashboard**: Officers can review applications and compare form data with AI-extracted data
- **Mismatch Detection**: Automatic flagging when form data doesn't match extracted document data
- **Government-Style UI**: Official AP Seva branding with Navy Blue and Gold color scheme

## Project Structure

```
/ap-seva-ai-prototype
├── /backend
│   ├── main.py              # FastAPI Entry point
│   ├── processor.py         # AI/OCR Logic (The "Brain")
│   ├── models.py            # Database schemas (Pydantic)
│   ├── requirements.txt     # Python dependencies
│   └── /uploads             # Temporary storage for citizen docs
├── /frontend
│   ├── /src
│   │   ├── /components      # Reusable UI (Navbar, Gov-Header)
│   │   ├── /pages           # The 4 main pages
│   │   │   ├── Intake.jsx
│   │   │   ├── Processing.jsx
│   │   │   ├── Dashboard.jsx
│   │   │   └── Verification.jsx
│   │   └── App.jsx          # Routing logic
│   ├── package.json
│   └── vite.config.js
└── README.md
```

## Setup Instructions

### Prerequisites

- Python 3.8 or higher
- Node.js 16 or higher
- npm or yarn

### Backend Setup

1. Navigate to the backend directory:
```bash
cd backend
```

2. Create a virtual environment (recommended):
```bash
python -m venv venv
```

3. Activate the virtual environment:
   - On Windows: `venv\Scripts\activate`
   - On Mac/Linux: `source venv/bin/activate`

4. Install dependencies:
```bash
pip install -r requirements.txt
```

5. Start the FastAPI server:
```bash
uvicorn main:app --reload --port 8000
```

The backend will be available at `http://localhost:8000`

### Frontend Setup

1. Navigate to the frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Start the development server:
```bash
npm run dev
```

The frontend will be available at `http://localhost:3000` and should open automatically in your browser.

## API Endpoints

### POST /apply
Submit a new application with file upload
- **Body**: Form data with `citizen_name`, `document_type`, `description`, and `file`
- **Response**: `{app_id, message, status}`

### GET /status/{app_id}
Get the processing status of an application
- **Response**: `{id, status, progress, message}`

### GET /details/{app_id}
Get detailed application information for verification
- **Response**: Full application details with form data and AI-extracted data

### GET /applications
Get all applications (for dashboard)
- **Response**: List of all applications

### POST /applications/{app_id}/decision
Submit officer decision
- **Body**: `decision` (APPROVE, REJECT, or RESUBMIT)

## Complete Application Flow

### Page 1: Application Intake (`/intake`)
- **What happens:** Citizen fills application form and uploads documents
- **Features:** Form validation, file upload, document type selection
- **Next:** Redirects to AI Processing page

### Page 2: AI Processing (`/processing/{app_id}`)
- **What happens:** Shows real-time AI processing with progress updates
- **Features:** Progress bar, step-by-step status, OCR simulation
- **Next:** Automatically redirects to Officer Login after completion

### Page 3: Officer Login (`/login`)
- **What happens:** Government officer logs in with credentials
- **Demo Credentials:** 
  - Username: `officer`
  - Password: `admin123`
- **Next:** Redirects to Officer Dashboard

### Page 4: Officer Dashboard (`/dashboard`)
- **What happens:** Officer sees all applications with status
- **Features:** Statistics, application list, real-time updates
- **Next:** Click any application to view verification details

### Page 5: Application Verification (`/verification/{app_id}`)
- **What happens:** Officer reviews form data vs AI-extracted data
- **Features:** 
  - Side-by-side comparison
  - Mismatch detection warnings
  - Confidence scores
  - OCR text display
- **Next:** Officer makes decision (Approve/Reject/Resubmit)

### Page 6: Decision Confirmation (`/confirmation/{app_id}`)
- **What happens:** Confirms officer's decision was recorded
- **Features:** Decision summary, auto-redirect to dashboard
- **Next:** Automatically returns to Dashboard after 5 seconds

## Technology Stack

### Backend
- FastAPI - Modern Python web framework
- Pydantic - Data validation
- Uvicorn - ASGI server

### Frontend
- React 18 - UI library
- React Router - Navigation
- Axios - HTTP client
- Vite - Build tool

## Notes

- The AI processing is simulated with a 5-second delay
- File uploads are stored in `backend/uploads/`
- Applications are stored in-memory (replace with database in production)
- The system randomly generates mismatches (~30% chance) for demonstration

## Development

To run both backend and frontend simultaneously:

**Terminal 1 (Backend):**
```bash
cd backend
uvicorn main:app --reload --port 8000
```

**Terminal 2 (Frontend):**
```bash
cd frontend
npm run dev
```

Then open `http://localhost:3000` in your browser.

## License

This is a prototype project for demonstration purposes.

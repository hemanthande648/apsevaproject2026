# AP Seva Portal - Deployment Guide

This guide covers deploying the AP Seva Portal to various hosting platforms.

## 🚀 Quick Deployment Options

### Option 1: Vercel (Recommended - Easiest)

#### Frontend Deployment:
1. **Install Vercel CLI:**
   ```bash
   npm i -g vercel
   ```

2. **Deploy Frontend:**
   ```bash
   cd frontend
   vercel
   ```
   Follow the prompts and select your project.

3. **Set Environment Variables:**
   - Go to Vercel Dashboard → Your Project → Settings → Environment Variables
   - Add: `VITE_API_URL` = `https://your-backend-url.vercel.app`

#### Backend Deployment:
1. **Deploy Backend:**
   ```bash
   cd backend
   vercel
   ```

2. **Update Frontend API URL:**
   - In Vercel Dashboard → Frontend Project → Environment Variables
   - Update `VITE_API_URL` to your backend URL

**Note:** For file uploads on Vercel, consider using:
- Vercel Blob Storage (for files)
- Or deploy backend to Railway/Render (see below)

---

### Option 2: Railway (Best for Backend)

#### Backend Deployment:
1. **Sign up at [railway.app](https://railway.app)**
2. **Create New Project → Deploy from GitHub**
3. **Select your repository and `backend` folder**
4. **Railway will auto-detect Python and deploy**
5. **Add Environment Variables:**
   - `ALLOWED_ORIGINS` = `https://your-frontend-url.vercel.app`

#### Frontend Deployment:
- Deploy to Vercel (see Option 1)
- Update `VITE_API_URL` to Railway backend URL

---

### Option 3: Render (Free Tier Available)

#### Backend Deployment:
1. **Sign up at [render.com](https://render.com)**
2. **Create New Web Service**
3. **Connect GitHub repository**
4. **Settings:**
   - Build Command: `pip install -r requirements.txt`
   - Start Command: `uvicorn main:app --host 0.0.0.0 --port $PORT`
   - Environment: `Python 3`
5. **Add Environment Variables:**
   - `ALLOWED_ORIGINS` = `https://your-frontend-url.onrender.com`

#### Frontend Deployment:
1. **Create New Static Site**
2. **Connect GitHub repository**
3. **Settings:**
   - Build Command: `npm install && npm run build`
   - Publish Directory: `dist`
4. **Add Environment Variables:**
   - `VITE_API_URL` = `https://your-backend.onrender.com`

---

### Option 4: AWS (Advanced)

#### Using AWS Elastic Beanstalk:
1. **Install EB CLI:**
   ```bash
   pip install awsebcli
   ```

2. **Initialize EB:**
   ```bash
   cd backend
   eb init -p python-3.9 ap-seva-backend
   eb create ap-seva-backend-env
   eb deploy
   ```

#### Using AWS Amplify (Frontend):
1. **Connect GitHub repository**
2. **Select `frontend` as app root**
3. **Build settings:**
   ```yaml
   version: 1
   frontend:
     phases:
       preBuild:
         commands:
           - cd frontend
           - npm install
       build:
         commands:
           - npm run build
     artifacts:
       baseDirectory: frontend/dist
       files:
         - '**/*'
   ```

---

### Option 5: Hostinger (VPS)

#### Using Docker:
1. **SSH into your Hostinger VPS**
2. **Install Docker:**
   ```bash
   curl -fsSL https://get.docker.com -o get-docker.sh
   sh get-docker.sh
   ```

3. **Clone repository:**
   ```bash
   git clone <your-repo-url>
   cd ap-project
   ```

4. **Deploy with Docker Compose:**
   ```bash
   docker-compose up -d
   ```

5. **Set up Nginx reverse proxy:**
   ```nginx
   server {
       listen 80;
       server_name yourdomain.com;

       location / {
           proxy_pass http://localhost:80;
       }

       location /api {
           proxy_pass http://localhost:8000;
       }
   }
   ```

---

## 📋 Pre-Deployment Checklist

### Backend:
- [ ] Update CORS origins in `main.py`
- [ ] Set up file storage (S3, Vercel Blob, or local)
- [ ] Configure environment variables
- [ ] Test all API endpoints
- [ ] Set up database (if needed)

### Frontend:
- [ ] Update API URL in environment variables
- [ ] Build production version: `npm run build`
- [ ] Test build locally: `npm run preview`
- [ ] Update CORS settings in backend

---

## 🔧 Environment Variables

### Backend:
```env
ALLOWED_ORIGINS=https://your-frontend-url.com
PYTHON_VERSION=3.9
PORT=8000
```

### Frontend:
```env
VITE_API_URL=https://your-backend-url.com
```

---

## 📦 Database Setup (Optional)

For production, replace in-memory storage with a database:

### Using PostgreSQL (Railway/Render):
1. Add to `requirements.txt`:
   ```
   sqlalchemy==2.0.23
   psycopg2-binary==2.9.9
   alembic==1.12.1
   ```

2. Update `backend/main.py` to use database instead of `applications_db`

---

## 🚨 Important Notes

1. **File Uploads:** 
   - Vercel has file size limits
   - Use external storage (S3, Vercel Blob) for production
   - Or deploy backend to Railway/Render

2. **CORS:** 
   - Always update `ALLOWED_ORIGINS` with your frontend URL
   - Never use `*` in production

3. **Environment Variables:**
   - Never commit `.env` files
   - Use platform-specific secret management

4. **HTTPS:**
   - All platforms provide HTTPS by default
   - Update API URLs to use `https://`

---

## 🆘 Troubleshooting

### Backend not connecting:
- Check CORS settings
- Verify environment variables
- Check backend logs

### File uploads failing:
- Verify file size limits
- Check storage permissions
- Use external storage for production

### Frontend can't reach backend:
- Verify `VITE_API_URL` is set correctly
- Check CORS configuration
- Ensure backend is running

---

## 📞 Support

For deployment issues, check:
- Platform documentation
- Application logs
- Network tab in browser DevTools


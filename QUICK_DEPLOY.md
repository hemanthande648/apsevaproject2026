# 🚀 Quick Deploy Guide - AP Seva Portal

## Fastest Way: Vercel + Railway

### Step 1: Deploy Backend to Railway (5 minutes)

1. Go to [railway.app](https://railway.app) and sign up
2. Click "New Project" → "Deploy from GitHub"
3. Select your repository
4. Railway will auto-detect Python
5. Add environment variable:
   - Key: `ALLOWED_ORIGINS`
   - Value: `https://your-frontend.vercel.app` (update after frontend deploy)
6. Copy your Railway backend URL (e.g., `https://ap-seva-backend.railway.app`)

### Step 2: Deploy Frontend to Vercel (5 minutes)

1. Go to [vercel.com](https://vercel.com) and sign up
2. Click "Add New Project" → Import from GitHub
3. Select your repository
4. Configure:
   - **Root Directory:** `frontend`
   - **Build Command:** `npm run build`
   - **Output Directory:** `dist`
5. Add environment variable:
   - Key: `VITE_API_URL`
   - Value: Your Railway backend URL from Step 1
6. Deploy!

### Step 3: Update Backend CORS

1. Go back to Railway dashboard
2. Update `ALLOWED_ORIGINS` environment variable:
   - Value: `https://your-frontend.vercel.app`
3. Redeploy backend

### Done! 🎉

Your app is now live at: `https://your-frontend.vercel.app`

---

## Alternative: Render (Free Tier)

### Backend:
1. Go to [render.com](https://render.com)
2. New → Web Service
3. Connect GitHub → Select `backend` folder
4. Build: `pip install -r requirements.txt`
5. Start: `uvicorn main:app --host 0.0.0.0 --port $PORT`
6. Add env: `ALLOWED_ORIGINS=https://your-frontend.onrender.com`

### Frontend:
1. New → Static Site
2. Connect GitHub → Select `frontend` folder
3. Build: `npm install && npm run build`
4. Publish: `dist`
5. Add env: `VITE_API_URL=https://your-backend.onrender.com`

---

## Using Docker (Any VPS)

```bash
# Clone repo
git clone <your-repo>
cd ap-project

# Deploy
docker-compose up -d
```

Access at: `http://your-server-ip`

---

## Need Help?

Check `DEPLOYMENT.md` for detailed instructions.


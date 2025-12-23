#!/bin/bash

echo "🚀 AP Seva Portal - Deployment Script"
echo "======================================"
echo ""

# Check if Vercel CLI is installed
if ! command -v vercel &> /dev/null; then
    echo "📦 Installing Vercel CLI..."
    npm install -g vercel
fi

echo ""
echo "Select deployment option:"
echo "1) Deploy Frontend to Vercel"
echo "2) Deploy Backend to Vercel"
echo "3) Deploy Both"
echo "4) Exit"
read -p "Enter choice [1-4]: " choice

case $choice in
    1)
        echo "📤 Deploying Frontend..."
        cd frontend
        vercel --prod
        ;;
    2)
        echo "📤 Deploying Backend..."
        cd backend
        vercel --prod
        ;;
    3)
        echo "📤 Deploying Backend first..."
        cd backend
        vercel --prod
        BACKEND_URL=$(vercel ls | grep -o 'https://[^ ]*' | head -1)
        echo "Backend URL: $BACKEND_URL"
        echo ""
        echo "📤 Deploying Frontend..."
        cd ../frontend
        vercel --prod -e VITE_API_URL=$BACKEND_URL
        ;;
    4)
        echo "Exiting..."
        exit 0
        ;;
    *)
        echo "Invalid choice"
        exit 1
        ;;
esac

echo ""
echo "✅ Deployment complete!"


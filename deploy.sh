#!/bin/bash

echo "🚀 AI Writing Studio Pro - Deployment Script"
echo "============================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check if we're in the right directory
if [ ! -f "docker-compose.yml" ]; then
    echo -e "${RED}Error: Please run this script from the project root directory${NC}"
    exit 1
fi

# Build Flutter web app
echo -e "${YELLOW}📦 Building Flutter web app...${NC}"
cd frontend

# Clean previous build
rm -rf build/web

# Build for web
flutter build web --release

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Flutter web app built successfully${NC}"
else
    echo -e "${RED}❌ Flutter build failed${NC}"
    exit 1
fi

# Go back to root
cd ..

echo ""
echo -e "${GREEN}🎉 Frontend ready for Netlify deployment!${NC}"
echo ""
echo "📁 Deployment Files:"
echo "   • frontend/build/web/ - Netlify deployment directory"
echo "   • netlify.toml - Netlify configuration"
echo "   • railway.json - Backend deployment config"
echo ""
echo "🌐 Deployment Steps:"
echo ""
echo "1. ${YELLOW}DEPLOY BACKEND (Railway):${NC}"
echo "   • Go to https://railway.app"
echo "   • Connect your GitHub repository"
echo "   • Add PostgreSQL database"
echo "   • Set environment variables:"
echo "     DATABASE_URL=postgresql://..."
echo "     STRIPE_SECRET_KEY=sk_live_..."
echo "     STRIPE_PUBLISHABLE_KEY=pk_live_..."
echo ""
echo "2. ${YELLOW}DEPLOY FRONTEND (Netlify):${NC}"
echo "   • Go to https://netlify.com"
echo "   • Drag & drop 'frontend/build/web' folder"
echo "   • Or connect GitHub repo and set:"
echo "     Build command: flutter build web --release"
echo "     Publish directory: build/web"
echo "   • Set environment variable:"
echo "     API_BASE_URL=https://your-backend.railway.app"
echo ""
echo "3. ${YELLOW}CONFIGURE DOMAIN (Optional):${NC}"
echo "   • Add custom domain in Netlify"
echo "   • Set up SSL certificate"
echo ""
echo -e "${GREEN}🚀 Your AI Writing Studio Pro will be live!${NC}"

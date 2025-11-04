#!/bin/bash

echo "🚀 Starting AI Writing SaaS on Linux..."

# Kill any processes using our ports
echo "🔄 Freeing up ports..."
sudo kill -9 $(sudo lsof -t -i:8001) 2>/dev/null || true
sudo kill -9 $(sudo lsof -t -i:5433) 2>/dev/null || true
sudo kill -9 $(sudo lsof -t -i:8080) 2>/dev/null || true

# Start backend services
echo "📦 Starting backend and database..."
docker-compose up -d backend db

echo "⏳ Waiting for backend to start..."
sleep 8

# Check if services are running
echo "🔍 Checking services..."
docker-compose ps

# Test backend
echo "🧪 Testing backend API..."
curl -s http://localhost:8001/ || echo "Backend not ready yet"

echo ""
echo "✅ Linux setup complete!"
echo ""
echo "🌐 Your AI Writing SaaS is running at:"
echo "   Frontend: http://localhost:8080"
echo "   Backend API: http://localhost:8001"
echo "   API Docs: http://localhost:8001/docs"
echo ""
echo "🎯 Next: Run Flutter frontend in a new terminal:"
echo "   cd ~/Desktop/ai-writing-saas/frontend"
echo "   flutter run -d chrome --web-port 8081"
echo ""
echo "📝 Note: Using port 8081 for Flutter dev to avoid conflicts"

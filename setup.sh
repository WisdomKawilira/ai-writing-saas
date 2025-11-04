#!/bin/bash

echo "🚀 Setting up AI Writing SaaS with Flutter..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker and try again."
    exit 1
fi

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
    echo "Creating .env file..."
    cat > .env << 'ENVEOF'
DATABASE_URL=postgresql://user:password@localhost:5432/ai_writing_saas
STRIPE_SECRET_KEY=sk_test_mock_key_123456
STRIPE_PUBLISHABLE_KEY=pk_test_mock_key_123456
ENVEOF
fi

echo "📦 Building and starting containers..."
docker-compose up --build -d

echo "⏳ Waiting for services to start..."
sleep 15

echo "✅ Setup complete!"
echo ""
echo "🌐 Your AI Writing SaaS is running at:"
echo "   Flutter Frontend: http://localhost:8080"
echo "   Backend API: http://localhost:8000"
echo "   API Docs: http://localhost:8000/docs"
echo ""
echo "📝 Next steps:"
echo "   1. Open http://localhost:8080 in your browser"
echo "   2. Click 'Continue with Demo Account'"
echo "   3. Start generating AI content!"
echo "   4. Check the API documentation at http://localhost:8000/docs"
echo ""
echo "To stop the application: docker-compose down"

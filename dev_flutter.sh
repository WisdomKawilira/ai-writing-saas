#!/bin/bash

echo "🚀 Starting Flutter development..."

cd frontend

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed. Please install Flutter first."
    echo "   Visit: https://flutter.dev/docs/get-started/install"
    exit 1
fi

# Get dependencies
echo "📦 Getting Flutter dependencies..."
flutter pub get

# Start Flutter web development server
echo "🌐 Starting Flutter web server..."
flutter run -d chrome --web-port=8080

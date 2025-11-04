#!/bin/bash

echo "🚀 Setting up Flutter environment..."

# Install Flutter
FLUTTER_VERSION="3.19.5"
FLUTTER_TAR="flutter_linux_$FLUTTER_VERSION-stable.tar.xz"

if [ ! -d "/opt/buildhome/.flutter" ]; then
    echo "📦 Installing Flutter $FLUTTER_VERSION..."
    wget -q "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/$FLUTTER_TAR"
    tar -xf "$FLUTTER_TAR" -C /opt/buildhome/
    mv /opt/buildhome/flutter /opt/buildhome/.flutter
    rm "$FLUTTER_TAR"
fi

export PATH="$PATH:/opt/buildhome/.flutter/bin"

echo "🔧 Configuring Flutter..."
flutter config --enable-web
flutter doctor

echo "📦 Getting dependencies..."
flutter pub get

echo "🏗️ Building Flutter web app..."
flutter build web --release --verbose

echo "✅ Build complete! Files in build/web/"

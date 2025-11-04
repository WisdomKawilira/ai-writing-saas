FROM ubuntu:20.04

# Install basic dependencies
RUN apt-get update && apt-get install -y \
    curl \
    unzip \
    xz-utils \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install Flutter
RUN git clone https://github.com/flutter/flutter.git /usr/local/flutter
ENV PATH="$PATH:/usr/local/flutter/bin"

# Precache Flutter for web
RUN flutter precache --web
RUN flutter config --enable-web

# Create a non-root user
RUN useradd -m -u 1000 flutter
USER flutter
WORKDIR /home/flutter/app

# Copy pubspec first for better caching
COPY pubspec.yaml .
RUN flutter pub get

# Copy the rest of the app
COPY . .

# Get dependencies
RUN flutter pub get

# Build the web app
RUN flutter build web --release

# Use nginx to serve the built app
USER root
RUN apt-get update && apt-get install -y nginx && rm -rf /var/lib/apt/lists/*
RUN cp -r build/web/* /var/www/html/

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]

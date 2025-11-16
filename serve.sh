#!/usr/bin/env bash

# Simple HTTP server for testing (no special headers - like S3)

BUILD_DIR="./build/web"

if [ ! -d "$BUILD_DIR" ]; then
    echo "Error: Build directory not found at $BUILD_DIR"
    echo "Please export the project first using Godot."
    exit 1
fi

echo "Starting HTTP server at http://localhost:8000"
echo "Press Ctrl+C to stop"
echo ""

cd "$BUILD_DIR"
python3 -m http.server 8000

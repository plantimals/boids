#!/usr/bin/env bash

# HTTP server for Godot WebGL export with required CORS headers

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

# Use Python to create a custom HTTP server with CORS headers
python3 -c "
import http.server
import socketserver

PORT = 8000

class CORSHTTPRequestHandler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        # Required headers for Godot 4.x web exports with SharedArrayBuffer
        self.send_header('Cross-Origin-Opener-Policy', 'same-origin')
        self.send_header('Cross-Origin-Embedder-Policy', 'require-corp')
        # Cache control
        self.send_header('Cache-Control', 'no-store, no-cache, must-revalidate')
        super().end_headers()

with socketserver.TCPServer(('', PORT), CORSHTTPRequestHandler) as httpd:
    print(f'Serving at http://localhost:{PORT}')
    httpd.serve_forever()
"

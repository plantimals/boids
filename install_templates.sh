#!/usr/bin/env bash

# Download and install Godot export templates

set -e

TEMPLATE_DIR="$HOME/.local/share/godot/export_templates"
TPZ_FILE="$TEMPLATE_DIR/Godot_v4.4.1-stable_export_templates.tpz"
URL="https://github.com/godotengine/godot/releases/download/4.4.1-stable/Godot_v4.4.1-stable_export_templates.tpz"

mkdir -p "$TEMPLATE_DIR"
cd "$TEMPLATE_DIR"

# Download if not already present
if [ ! -f "$TPZ_FILE" ]; then
    echo "Downloading Godot 4.4.1 export templates (1.1GB)..."
    wget -c "$URL"
else
    echo "Template file already exists, skipping download."
fi

echo "Extracting templates..."
unzip -q "$TPZ_FILE"

# Rename to expected directory name
if [ -d "templates" ]; then
    rm -rf 4.4.1.stable  # Remove if exists
    mv templates 4.4.1.stable
    echo "Export templates installed successfully!"
    echo "Location: $TEMPLATE_DIR/4.4.1.stable"
else
    echo "Error: templates directory not found after extraction"
    exit 1
fi

# Clean up
rm "$TPZ_FILE"

echo "Done! You can now export your Godot project to WebGL."

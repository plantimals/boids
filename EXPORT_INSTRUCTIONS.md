# WebGL Export Instructions

## Prerequisites

1. **Godot 4.x** installed on your system
2. **WebGL export templates** installed

### NixOS Setup

This project includes a `shell.nix` for a reproducible environment:

```bash
cd /home/rob/git/go/boids
nix-shell
```

**Running the project:**
- `godot` or `godot --path .` - Open editor with menus
- `godot --path . --run` - Run game directly (no menus)

### Installing Export Templates (NixOS)

**Via Godot Editor:**
1. `nix-shell` (to enter the environment)
2. `godot --path .` (to open editor - note: NO --run flag!)
3. Go to **Project → Export**
4. Click **Manage Export Templates**
5. Click **Download and Install**

**Manual Download:**
```bash
mkdir -p ~/.local/share/godot/export_templates
cd ~/.local/share/godot/export_templates
wget https://github.com/godotengine/godot/releases/download/4.4.1-stable/Godot_v4.4.1-stable_export_templates.tpz
unzip Godot_v4.4.1-stable_export_templates.tpz
mv templates 4.4.1.stable
rm Godot_v4.4.1-stable_export_templates.tpz
```

## Exporting for WebGL

### Using Godot Editor (Recommended)

1. Open the project in Godot 4.x
2. Go to **Project → Export**
3. Select the "Web" preset (already configured)
4. Click **Export Project**
5. Choose output location (default: `./build/web/`)
6. Click **Save**

### Using Command Line

```bash
# From the project root
godot --headless --export-release "Web" ./build/web/index.html
```

## Testing the Export

### Option 1: Python Simple Server

```bash
cd build/web
python3 -m http.server 8000
```

Then open http://localhost:8000 in your browser.

### Option 2: Using the included server script

```bash
./serve.sh
```

This will start a simple Python HTTP server in the build directory.

### Option 3: Any web server

The exported files are static HTML/JS/WASM, so any web server will work:
- nginx
- Apache
- Node.js `http-server`
- `php -S localhost:8000`

## Important Notes

1. **CORS**: WebGL exports must be served from a web server, not opened as a local file
2. **SharedArrayBuffer**: For best performance, ensure your server sends these headers:
   ```
   Cross-Origin-Opener-Policy: same-origin
   Cross-Origin-Embedder-Policy: require-corp
   ```
3. **File Size**: The export will be ~30-50MB due to Godot engine inclusion
4. **Browser Compatibility**: Works best in Chrome, Firefox, Edge (modern versions)

## Troubleshooting

**Black screen or loading forever**:
- Check browser console for errors
- Ensure files are being served from a web server (not file://)
- Try a different browser

**Performance issues**:
- Reduce number of boids (edit main.tscn, set boid_count to 50)
- Disable trails in boid.tscn (set trail_enabled to false)

**Export fails**:
- Verify export templates are installed
- Check Godot version matches template version
- Ensure main scene is set in project.godot

## Embedding in a Website

The exported `index.html` can be embedded in an iframe:

```html
<iframe
  src="path/to/boids/index.html"
  width="1280"
  height="720"
  style="border: none;"
></iframe>
```

Or you can customize the HTML wrapper to integrate with your site design.

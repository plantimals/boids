{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    godot_4
    python3  # for the HTTP server (serve.sh)
    unzip    # for extracting export templates
    wget     # for downloading export templates
  ];

  shellHook = ''
    echo "Boids Aquarium Development Environment"
    echo "======================================="
    echo ""
    echo "Available commands:"
    echo "  godot          - Open Godot editor"
    echo "  godot --path . - Open this project in editor"
    echo "  godot --path . --run - Run the game directly"
    echo ""
    echo "Export templates location: ~/.local/share/godot/export_templates/"
    echo ""
  '';
}

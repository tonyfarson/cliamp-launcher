#!/usr/bin/env bash
# Installs the cliamp desktop launcher and icon for the current user.
# Safe to re-run. Run `./install.sh uninstall` to remove everything it adds.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ICON_DIR="$HOME/.local/share/icons/hicolor/512x512/apps"
APPS_DIR="$HOME/.local/share/applications"

require() {
    command -v "$1" >/dev/null 2>&1 || {
        echo "error: required tool '$1' not found ($2)" >&2
        exit 1
    }
}

install_icon() {
    local resize_cmd
    if command -v magick >/dev/null 2>&1; then
        resize_cmd=(magick "$HERE/cliamp-icon.png" -resize 512x512)
    else
        require convert "ImageMagick, for resizing the source icon"
        resize_cmd=(convert "$HERE/cliamp-icon.png" -resize 512x512)
    fi
    mkdir -p "$ICON_DIR"
    "${resize_cmd[@]}" "$ICON_DIR/cliamp.png"
}

install_launcher() {
    mkdir -p "$APPS_DIR"
    cp "$HERE/cliamp.desktop" "$APPS_DIR/cliamp.desktop"
    cp "$HERE/cliamp-url-handler.desktop" "$APPS_DIR/cliamp-url-handler.desktop"
}

refresh_caches() {
    gtk-update-icon-cache -f -t "$HOME/.local/share/icons/hicolor" >/dev/null 2>&1 || true
    update-desktop-database "$APPS_DIR" >/dev/null 2>&1 || true
    command -v kbuildsycoca6 >/dev/null 2>&1 && kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
}

do_install() {
    echo "Installing icon..."
    install_icon
    echo "Installing desktop launcher..."
    install_launcher
    echo "Refreshing caches..."
    refresh_caches
    cat <<EOF

Done. Requires cliamp on your PATH (~/.local/bin is the usual place) and Alacritty
installed. Find "cliamp" in your app menu / dock.
EOF
}

do_uninstall() {
    rm -f "$APPS_DIR/cliamp.desktop" "$APPS_DIR/cliamp-url-handler.desktop"
    rm -f "$ICON_DIR/cliamp.png"
    refresh_caches
    echo "Removed."
}

case "${1:-install}" in
    install) do_install ;;
    uninstall) do_uninstall ;;
    *)
        echo "usage: $0 [install|uninstall]" >&2
        exit 1
        ;;
esac

#!/bin/bash

echo "=== Test de l'environnement Sway ==="

# Configuration de l'environnement
export XDG_RUNTIME_DIR=/tmp/runtime-$(id -u)
mkdir -p $XDG_RUNTIME_DIR
chmod 700 $XDG_RUNTIME_DIR
export WAYLAND_DISPLAY=wayland-0
export XDG_SESSION_TYPE=wayland
export XDG_CURRENT_DESKTOP=sway

echo "Variables d'environnement:"
echo "XDG_RUNTIME_DIR: $XDG_RUNTIME_DIR"
echo "WAYLAND_DISPLAY: $WAYLAND_DISPLAY"
echo "XDG_SESSION_TYPE: $XDG_SESSION_TYPE"

echo ""
echo "Test de Sway en mode debug:"
echo "Appuyez sur Ctrl+C pour arrêter le test"

# Test de Sway avec timeout
timeout 10s sway -d 2>&1 | head -30

echo ""
echo "Test terminé"
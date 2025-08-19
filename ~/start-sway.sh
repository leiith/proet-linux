#!/bin/bash

# Script pour démarrer Sway dans un environnement virtuel
# Configuration de l'environnement Wayland

# Définir XDG_RUNTIME_DIR
export XDG_RUNTIME_DIR=/tmp/runtime-$(id -u)
mkdir -p $XDG_RUNTIME_DIR
chmod 700 $XDG_RUNTIME_DIR

# Définir WAYLAND_DISPLAY
export WAYLAND_DISPLAY=wayland-0

# Définir d'autres variables d'environnement utiles
export XDG_SESSION_TYPE=wayland
export XDG_CURRENT_DESKTOP=sway

# Démarrer Sway en mode debug pour voir les messages
echo "Démarrage de Sway..."
echo "XDG_RUNTIME_DIR: $XDG_RUNTIME_DIR"
echo "WAYLAND_DISPLAY: $WAYLAND_DISPLAY"

# Lancer Sway
sway -d
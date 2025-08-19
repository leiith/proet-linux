#!/bin/bash

# Script pour lancer Sway dans un environnement virtuel
# Résout le problème "logged out"

echo "=== Lancement de Sway ==="

# Configuration de l'environnement Wayland
export XDG_RUNTIME_DIR=/tmp/runtime-$(id -u)
mkdir -p $XDG_RUNTIME_DIR
chmod 700 $XDG_RUNTIME_DIR

export WAYLAND_DISPLAY=wayland-0
export XDG_SESSION_TYPE=wayland
export XDG_CURRENT_DESKTOP=sway

# Vérification de l'environnement
echo "Configuration de l'environnement:"
echo "  XDG_RUNTIME_DIR: $XDG_RUNTIME_DIR"
echo "  WAYLAND_DISPLAY: $WAYLAND_DISPLAY"
echo "  XDG_SESSION_TYPE: $XDG_SESSION_TYPE"
echo ""

# Vérification que Sway est installé
if ! command -v sway &> /dev/null; then
    echo "Erreur: Sway n'est pas installé"
    echo "Installez-le avec: sudo apt install sway"
    exit 1
fi

echo "Démarrage de Sway..."
echo "Utilisez Mod4+Shift+E pour quitter Sway"
echo ""

# Lancement de Sway
sway
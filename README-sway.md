# Résolution du problème "logged out" avec Sway

## Problème identifié

Le message "logged out" lors du lancement de Sway était causé par un environnement mal configuré. Vous étiez dans un environnement X11 virtuel (Xvfb) mais Sway nécessite un environnement Wayland natif.

## Solution

### 1. Installation de Sway
```bash
sudo apt update && sudo apt install sway
```

### 2. Configuration de l'environnement
Les variables d'environnement suivantes doivent être définies :
- `XDG_RUNTIME_DIR` : Répertoire de runtime pour Wayland
- `WAYLAND_DISPLAY` : Affichage Wayland
- `XDG_SESSION_TYPE` : Type de session (wayland)
- `XDG_CURRENT_DESKTOP` : Bureau actuel (sway)

### 3. Scripts créés

#### `/workspace/launch-sway.sh`
Script principal pour lancer Sway avec la configuration appropriée.

#### `/workspace/test-sway.sh`
Script de test pour diagnostiquer les problèmes.

#### `/workspace/start-sway.sh`
Script de démarrage avec mode debug.

### 4. Configuration Sway
Le fichier de configuration a été modifié pour un environnement virtuel :
- Résolution fixée à 1024x768
- Fond noir
- Configuration clavier basique

## Utilisation

Pour lancer Sway :
```bash
/workspace/launch-sway.sh
```

Pour tester l'environnement :
```bash
/workspace/test-sway.sh
```

## Raccourcis clavier Sway

- `Mod4+Return` : Ouvrir un terminal
- `Mod4+D` : Menu d'applications
- `Mod4+Shift+E` : Quitter Sway
- `Mod4+Shift+C` : Recharger la configuration

## Dépannage

Si vous rencontrez encore des problèmes :

1. Vérifiez que Sway est installé :
   ```bash
   which sway
   ```

2. Vérifiez les variables d'environnement :
   ```bash
   echo $XDG_RUNTIME_DIR
   echo $WAYLAND_DISPLAY
   ```

3. Consultez les logs :
   ```bash
   sway -d 2>&1 | head -20
   ```

## Notes importantes

- Sway nécessite un environnement Wayland, pas X11
- Les variables d'environnement doivent être définies avant le lancement
- Le répertoire `XDG_RUNTIME_DIR` doit exister et avoir les bonnes permissions
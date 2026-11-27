#!/bin/bash
# Started by "Zelda3 Editor.app": runs the map editor server.
cd "$(dirname "$0")/../../../zelda3" 2>/dev/null || {
  echo "Dossier zelda3 introuvable : « Zelda3 Editor.app » doit être à côté du dossier zelda3."
  read -r -p "Entrée pour fermer"
  exit 1
}
printf '\033]0;Éditeur Zelda3\007'
echo "Éditeur Zelda3 — http://localhost:8765"
echo "Ferme cette fenêtre pour arrêter l'éditeur."
echo
exec /usr/bin/python3 tools/map_editor/server.py

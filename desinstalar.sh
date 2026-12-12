#!/bin/bash
# Quita la impresora y el driver DCP-T220 Mac. Correr con sudo.
set -uo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(id -u)" = 0 ] || { echo "Correr con: sudo bash $0"; exit 1; }
lpadmin -x Brother_DCP_T220 2>/dev/null && echo "Impresora quitada"
rm -rf /Library/Printers/DCPT220Mac
rm -f /Library/Printers/PPDs/Contents/Resources/Brother-DCP-T220-Mac.ppd
echo "Driver quitado. iPrint&Scan sigue igual."

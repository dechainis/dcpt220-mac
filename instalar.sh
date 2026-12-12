#!/bin/bash
# Instala el driver DCP-T220 Mac y agrega la impresora. Correr con sudo.
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(id -u)" = 0 ] || { echo "Correr con: sudo bash $0"; exit 1; }
AQUI="$(cd "$(dirname "$0")" && pwd)"
DIR=/Library/Printers/DCPT220Mac
COLA=Brother_DCP_T220
install -d -o root -g wheel -m 755 "$DIR"
install -o root -g wheel -m 755 "$AQUI/driver/dcpt220-filter" "$DIR/dcpt220-filter"
install -o root -g wheel -m 644 "$AQUI/driver/dcpt220.ppd" "$DIR/dcpt220.ppd"
install -o root -g wheel -m 644 "$AQUI/driver/dcpt220.ppd" /Library/Printers/PPDs/Contents/Resources/Brother-DCP-T220-Mac.ppd
echo "Driver copiado en $DIR"
URI="$(lpinfo --timeout 15 -v 2>/dev/null | awk '$1=="direct" && $2 ~ /^usb:\/\/Brother\/DCP-T220/ {print $2; exit}' || true)"
if [ -z "$URI" ]; then
  echo "No veo la DCP-T220 por USB. Préndela, conéctala y vuelve a correr el instalador."
  exit 1
fi
lpadmin -p "$COLA" -D "Brother DCP-T220" -L "USB" -v "$URI" -P "$DIR/dcpt220.ppd" -E \
  -o PageSize=A4 -o printer-is-shared=false
echo "Lista: la impresora '$COLA' ya aparece en Word (Cmd+P)."

#!/bin/bash
# Genera dist/DCP-T220-Mac-<versión>.pkg, .dmg y SHA256SUMS.txt
set -euo pipefail
export COPYFILE_DISABLE=1
VERSION="${1:-1.0.0}"
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
DIST="$RAIZ/dist"; rm -rf "$DIST"; mkdir -p "$DIST"
P="$TMP/payload"
install -d -m 755 "$P/Library/Printers/DCPT220Mac" "$P/Library/Printers/PPDs/Contents/Resources"
install -m 755 "$RAIZ/driver/dcpt220-filter" "$P/Library/Printers/DCPT220Mac/"
install -m 644 "$RAIZ/driver/dcpt220.ppd" "$P/Library/Printers/DCPT220Mac/"
install -m 644 "$RAIZ/driver/dcpt220.ppd" "$P/Library/Printers/PPDs/Contents/Resources/Brother-DCP-T220-Mac.ppd"
xattr -cr "$P"
pkgbuild --root "$P" --scripts "$RAIZ/packaging/scripts" --ownership recommended \
  --identifier io.github.dechainis.dcpt220-mac --version "$VERSION" --install-location / "$TMP/componente.pkg"
cat > "$TMP/Distribution.xml" <<XML
<?xml version="1.0" encoding="utf-8"?>
<installer-gui-script minSpecVersion="2">
  <title>Brother DCP-T220 para Mac</title>
  <welcome file="welcome.html" mime-type="text/html"/>
  <license file="LICENSE.txt" mime-type="text/plain"/>
  <conclusion file="conclusion.html" mime-type="text/html"/>
  <options customize="never" require-scripts="false" hostArchitectures="arm64,x86_64"/>
  <domains enable_localSystem="true" enable_currentUserHome="false" enable_anywhere="false"/>
  <choices-outline><line choice="driver"/></choices-outline>
  <choice id="driver" visible="false"><pkg-ref id="io.github.dechainis.dcpt220-mac"/></choice>
  <pkg-ref id="io.github.dechainis.dcpt220-mac" version="$VERSION">componente.pkg</pkg-ref>
</installer-gui-script>
XML
R="$TMP/res"; mkdir -p "$R"
cp "$RAIZ/packaging/resources/"*.html "$R/"; cp "$RAIZ/LICENSE" "$R/LICENSE.txt"
PKG="$DIST/DCP-T220-Mac-$VERSION.pkg"
productbuild --distribution "$TMP/Distribution.xml" --resources "$R" --package-path "$TMP" "$PKG"
V="$TMP/dmg"; mkdir -p "$V"
cp "$PKG" "$V/Instalar DCP-T220 Mac.pkg"
cp "$RAIZ/LEEME.txt" "$V/LEEME.txt"
cp "$RAIZ/desinstalar.sh" "$V/desinstalar.sh"
hdiutil create -quiet -volname "DCP-T220 Mac" -srcfolder "$V" -format UDZO -ov "$DIST/DCP-T220-Mac-$VERSION.dmg"
( cd "$DIST" && shasum -a 256 -- *.pkg *.dmg > SHA256SUMS.txt )
echo "Listo:"; ls -la "$DIST"

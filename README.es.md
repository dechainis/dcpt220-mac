# Brother DCP-T220 para Mac

🇬🇧 [Read in English](README.md)

Imprime en la **Brother DCP-T220** (USB) desde **Word, Excel, Pages, Vista Previa** y cualquier app de macOS con **Cmd+P**, sin pasar por Brother iPrint&Scan.

> Proyecto comunitario. No es oficial ni está respaldado por Brother.

## ¿Por qué hace falta?

Brother no publica un driver de impresión de macOS para la DCP-T220: su página dice *"Use Brother iPrint&Scan to print. This model does not support AirPrint."* La impresora:

- no expone IPP sobre USB (interfaz USB 7/1/**2**, no 7/1/4), así que macOS no puede usarla sin driver;
- se identifica como `CMD:HBP,PJL`: no entiende PostScript, PCL ni PDF.

Este driver usa lo que macOS ya trae (`cgpdftoraster` genera PWG Raster) y un filtro de ~45 líneas que envuelve cada trabajo en los comandos PJL que la DCP-T220 acepta (`@PJL ENTER LANGUAGE=PWGRASTER`).

## Instalar (recomendado: DMG)

1. Descarga el `.dmg` de [Releases](https://github.com/dechainis/dcpt220-mac/releases/latest) y ábrelo.
2. Conecta la DCP-T220 por USB y préndela.
3. Abre **Instalar DCP-T220 Mac.pkg** → Continuar → Aceptar → Instalar → contraseña de tu Mac.
4. En cualquier app: **Cmd+P → Brother DCP-T220**.

### "No se puede abrir porque es de un desarrollador no identificado"

El instalador no está firmado ni notarizado por Apple. Ve a **Ajustes del Sistema → Privacidad y seguridad**, baja hasta el aviso del instalador y pulsa **Abrir de todos modos**. No desactives Gatekeeper.

Puedes comprobar el archivo antes de instalar:

```sh
# Prueba que el archivo lo generó GitHub Actions desde el código público
gh attestation verify DCP-T220-Mac-*.dmg -R dechainis/dcpt220-mac

# O compara el checksum con SHA256SUMS.txt del release
# VirusTotal (DMG v1.0.2, 0/58 detecciones): https://www.virustotal.com/gui/file/336a91b89dd404699c1359078ac1aa1451bbb97140e3f9e63ea7b42e4d13834d
shasum -a 256 DCP-T220-Mac-*.dmg
```

### Si la impresora no estaba conectada al instalar

**Ajustes del Sistema → Impresoras y escáneres → Agregar impresora** → elige la DCP-T220 (USB) → en **Usar**, *Seleccionar software* → busca **Brother DCP-T220 Mac**.

## Instalar desde el código (Terminal)

```sh
git clone https://github.com/dechainis/dcpt220-mac.git
cd dcpt220-mac
sudo bash instalar.sh
```

## Opciones de impresión

| Opción | Valores |
|---|---|
| Calidad | Borrador (300 dpi), **Normal** (600 dpi), Alta (600 dpi, render HIGH) |
| Color | Color, Blanco y negro |
| Papel | **A4**, Carta, Oficio (Legal), A5 |

## Desinstalar

```sh
sudo bash desinstalar.sh
```

Quita la impresora `Brother_DCP_T220`, `/Library/Printers/DCPT220Mac` y su PPD. No toca iPrint&Scan.

## Qué instala

| Ruta | Contenido |
|---|---|
| `/Library/Printers/DCPT220Mac/dcpt220-filter` | Filtro CUPS (shell script) |
| `/Library/Printers/DCPT220Mac/dcpt220.ppd` | Descripción de la impresora |
| `/Library/Printers/PPDs/Contents/Resources/Brother-DCP-T220-Mac.ppd` | El mismo PPD, para que aparezca en *Agregar impresora* |

Sin servicios en segundo plano, sin conexiones a internet, sin extensiones de kernel. El filtro solo envía `@PJL SET` (ajustes del trabajo) y nunca `@PJL DEFAULT`, así que no cambia la configuración guardada de la impresora.

## Compatibilidad

| | Estado |
|---|---|
| macOS 27 · Apple Silicon | Probado |
| Otras versiones de macOS / Intel | Debería funcionar (todo es shell + CUPS), no probado |
| Escaneo, nivel de tinta, sin bordes | No incluido (usa iPrint&Scan para escanear) |

macOS muestra al instalar: *"Printer drivers are deprecated and will stop working in a future version of CUPS"*. Es un aviso de Apple para todos los drivers PPD; hoy funcionan, pero una versión futura de macOS podría dejarlos sin soporte.

## Seguridad

Ver [SECURITY.md](SECURITY.md): qué hace y qué no hace el driver, y cómo reportar una vulnerabilidad en privado. Cada cambio pasa por ShellCheck en CI.

## Generar el instalador

```sh
bash packaging/build.sh 1.0.0   # crea dist/*.pkg, dist/*.dmg y SHA256SUMS.txt
```

Para distribuirlo sin el aviso de Gatekeeper haría falta firmarlo con un certificado *Developer ID Installer* y notarizarlo con Apple.

## Créditos

El formato del sobre PJL + PWG Raster para esta impresora se documentó primero en [zama-tui/brother-pwg-macos](https://github.com/zama-tui/brother-pwg-macos). Este proyecto es una implementación propia y más pequeña, con interfaz en español.

## Licencia

MIT. Brother es marca de su titular.

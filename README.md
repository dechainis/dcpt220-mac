# Brother DCP-T220 for Mac

🇪🇸 [Leer en español](README.es.md)

[![CI](https://github.com/dechainis/dcpt220-mac/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/dechainis/dcpt220-mac/actions/workflows/ci.yml) [![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dechainis/dcpt220-mac/badge)](https://scorecard.dev/viewer/?uri=github.com/dechainis/dcpt220-mac) [![VirusTotal](https://img.shields.io/badge/VirusTotal-0%2F58%20clean-brightgreen?logo=virustotal)](https://www.virustotal.com/gui/file/336a91b89dd404699c1359078ac1aa1451bbb97140e3f9e63ea7b42e4d13834d)

Print to the **Brother DCP-T220** (USB) from **Word, Excel, Pages, Preview** and any macOS app with **Cmd+P**, without going through Brother iPrint&Scan.

> Community project. Not official or endorsed by Brother.

## Why is this needed?

Brother doesn't ship a macOS print driver for the DCP-T220. Their download page says: *"Use Brother iPrint&Scan to print. This model does not support AirPrint."* The printer:

- doesn't expose IPP over USB (USB interface 7/1/**2**, not 7/1/4), so macOS can't use it driverless;
- identifies itself as `CMD:HBP,PJL`: it doesn't understand PostScript, PCL or PDF.

This driver uses what macOS already ships (`cgpdftoraster` renders PWG Raster) plus a ~45-line filter that wraps each job in the PJL commands the DCP-T220 accepts (`@PJL ENTER LANGUAGE=PWGRASTER`).

## Install (recommended: DMG)

1. Download the `.dmg` from [Releases](https://github.com/dechainis/dcpt220-mac/releases/latest) and open it.
2. Connect the DCP-T220 via USB and turn it on.
3. Open **Instalar DCP-T220 Mac.pkg** → Continue → Agree → Install → enter your Mac password.
4. In any app: **Cmd+P → Brother DCP-T220**.

### "Can't be opened because it is from an unidentified developer"

The installer isn't signed or notarized by Apple. Go to **System Settings → Privacy & Security**, scroll to the installer notice and click **Open Anyway**. Don't disable Gatekeeper.

You can verify the file before installing:

```sh
# Proves the file was built by GitHub Actions from this repo's public source
gh attestation verify DCP-T220-Mac-*.dmg -R dechainis/dcpt220-mac

# Or compare the checksum with SHA256SUMS.txt in the release
# VirusTotal (v1.0.2 DMG, 0/58 detections): https://www.virustotal.com/gui/file/336a91b89dd404699c1359078ac1aa1451bbb97140e3f9e63ea7b42e4d13834d
shasum -a 256 DCP-T220-Mac-*.dmg
```

### If the printer wasn't connected during install

**System Settings → Printers & Scanners → Add Printer** → choose the DCP-T220 (USB) → under **Use**, *Select Software* → search for **Brother DCP-T220 Mac**.

## Install from source (Terminal)

```sh
git clone https://github.com/dechainis/dcpt220-mac.git
cd dcpt220-mac
sudo bash instalar.sh
```

## Print options

The print dialog options are labeled in Spanish:

| Option | Values |
|---|---|
| Calidad (Quality) | Borrador / Draft (300 dpi), **Normal** (600 dpi), Alta / High (600 dpi, HIGH rendering) |
| Color | Color, Blanco y negro (Grayscale) |
| Papel (Paper) | **A4**, Carta (Letter), Oficio (Legal), A5 |

## Uninstall

```sh
sudo bash desinstalar.sh
```

Removes the `Brother_DCP_T220` printer, `/Library/Printers/DCPT220Mac` and its PPD. iPrint&Scan is left untouched.

## What it installs

| Path | Contents |
|---|---|
| `/Library/Printers/DCPT220Mac/dcpt220-filter` | CUPS filter (shell script) |
| `/Library/Printers/DCPT220Mac/dcpt220.ppd` | Printer description |
| `/Library/Printers/PPDs/Contents/Resources/Brother-DCP-T220-Mac.ppd` | Same PPD, so it shows up in *Add Printer* |

No background services, no network connections, no kernel extensions. The filter only sends `@PJL SET` (per-job settings) and never `@PJL DEFAULT`, so it doesn't change the printer's saved configuration.

## Compatibility

| | Status |
|---|---|
| macOS 27 · Apple Silicon | Tested |
| Other macOS versions / Intel | Should work (it's all shell + CUPS), not tested |
| Scanning, ink levels, borderless | Not included (use iPrint&Scan to scan) |

During install macOS prints: *"Printer drivers are deprecated and will stop working in a future version of CUPS"*. That's Apple's warning for all PPD drivers; they work today, but a future macOS release could drop support.

## Security

See [SECURITY.md](SECURITY.md) for what the driver can and can't do, and how to report a vulnerability privately. Every change is checked by ShellCheck in CI.

## Build the installer

```sh
bash packaging/build.sh 1.0.0   # creates dist/*.pkg, dist/*.dmg and SHA256SUMS.txt
```

Distributing it without the Gatekeeper warning would require signing with a *Developer ID Installer* certificate and notarizing with Apple.

## Credits

The PJL + PWG Raster envelope for this printer was first documented by [zama-tui/brother-pwg-macos](https://github.com/zama-tui/brother-pwg-macos). This project is a smaller, from-scratch implementation with a Spanish-language UI.

## License

MIT. Brother is a trademark of its owner.

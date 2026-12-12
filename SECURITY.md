# Security Policy

## Reporting a vulnerability

Please **do not open a public issue**. Use GitHub's private reporting instead:
**Security → Report a vulnerability** on this repository.

You'll get a reply within 7 days.

## What this driver can and can't do

- Installs three files under `/Library/Printers` (see the README).
- Runs only as a CUPS filter while a print job is processed, as CUPS's unprivileged print user.
- Makes **no network connections**, installs **no background services** and **no kernel extensions**.
- Sends only per-job `@PJL SET` commands to the printer, never `@PJL DEFAULT`; CI enforces this.
- The document title is never forwarded to the printer, so it can't inject PJL commands.

## Verifying a release

Releases from v1.0.1 onward are built by GitHub Actions and carry a signed build-provenance attestation:

```sh
gh attestation verify DCP-T220-Mac-1.0.1.dmg -R dechainis/dcpt220-mac
```

Checksums are in `SHA256SUMS.txt` attached to each release.

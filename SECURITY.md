# Security Policy

## Supported versions

Only the latest release receives fixes: https://github.com/dechainis/dcpt220-mac/releases/latest

## Reporting a vulnerability

Please **do not open a public issue**. Report it privately through GitHub Security Advisories:

https://github.com/dechainis/dcpt220-mac/security/advisories/new

Include the macOS version, the release you installed and the steps to reproduce.

## Disclosure process

- We acknowledge a report within **7 days**.
- We aim to publish a fixed release within **30 days** of confirming the issue.
- Once a fix is released we publish a GitHub Security Advisory crediting the reporter (unless you prefer to stay anonymous).
- Please give us **90 days** before disclosing publicly.

## What this driver can and can't do

- Installs three files under `/Library/Printers` (see the README).
- Runs only as a CUPS filter while a print job is processed, as CUPS's unprivileged print user.
- Makes **no network connections**, installs **no background services** and **no kernel extensions**.
- Sends only per-job `@PJL SET` commands to the printer, never `@PJL DEFAULT`; CI enforces this.
- The document title is never forwarded to the printer, so it can't inject PJL commands.

## Verifying a release

Releases from v1.0.1 onward are built by GitHub Actions and carry a signed build-provenance attestation (also attached to the release as `*.intoto.jsonl`):

```sh
gh attestation verify DCP-T220-Mac-1.0.2.dmg -R dechainis/dcpt220-mac
```

Checksums are in `SHA256SUMS.txt` attached to each release.

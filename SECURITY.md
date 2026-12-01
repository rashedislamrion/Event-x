# Security Policy

## Supported Versions

| Version | Supported |
| ------- | --------- |
| 1.0.x   | Yes       |

## Reporting a Vulnerability

If you discover a security vulnerability in **Event X (`flutter_event_x`)**, please report it responsibly rather than opening a public issue:

- Contact the maintainer: **Rashed Islam Rion** (`@rashedislamrion` on GitHub)
- Include steps to reproduce, affected files, and potential impact.

## Security & Privacy Notes for Contributors

- **No Secrets in VCS:** Never commit `.env`, signing keystores (`*.jks`, `*.keystore`), `key.properties`, or API tokens.
- **Mock Data Only:** Features such as Authentication, Wallet, Payment Methods, and NID Verification currently operate with local/mock data for demonstration purposes. Do not commit real National ID (NID) numbers, personal phone numbers, or financial records.
- **Dynamic QR Tokens:** Digital tickets generate time-based rotating QR payloads (`EVENTX:<ticketId>:<token>`) on the client; production deployments must pair this with server-side cryptographic signing and verification.

# Security & Privacy — Event X (`flutter_event_x`)

## Current Security Posture
- **No Secrets Committed:** The repository contains no API keys, private tokens, signing keystores (`*.jks`, `*.keystore`), or service account files.
- **Mocked Sensitive Flows:** Authentication (`LoginScreen`), `WalletScreen`, `PaymentMethodsScreen`, and NID Verification (`NidVerificationScreen`, `NidUploadScreen`, `NidDetailsFormScreen`) currently run purely on client-side UI/mock state.
- **QR Payload:** `EnhancedQRScreen` generates a client-side rotating string (`EVENTX:<ticketId>:<token>`). Before production launch, this should be replaced with a server-signed JWT or HMAC token verified by a gate scanner API.

## Guidelines for Production Hardening
1. Never commit `.env`, `android/key.properties`, or `*.jks` / `*.keystore` files.
2. Store payment gateway secrets on a secure backend — never embed secret keys in Flutter client code.
3. Encrypt and transmit NID verification documents over TLS directly to an authenticated, access-controlled backend.
4. Replace mock authentication in `UserProvider` with a verified identity provider (e.g., OAuth2 / JWT / Firebase Auth).

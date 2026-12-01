# Contributing to Event X

Thank you for your interest in contributing to **Event X (`flutter_event_x`)**!

## Development Setup

1. Ensure you have Flutter installed (Dart SDK `>=3.0.0 <4.0.0`).
2. Clone the repository:
   ```bash
   git clone https://github.com/rashedislamrion/Event-x.git
   cd Event-x
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run static analysis and tests before making changes:
   ```bash
   flutter analyze
   flutter test
   ```

## Coding Standards

- Follow the lint rules configured in `analysis_options.yaml` (`package:flutter_lints/flutter.yaml`).
- Keep UI components modular under `lib/screens/<feature>/widgets/`.
- Place data models in `lib/models/` and shared utilities in `lib/utils/`.
- Preserve existing `Provider` (`UserProvider`) state management patterns.
- Never commit API keys, keystores, `.env` files, or real user/NID data.

## Pull Request Process

1. Fork the repository and create a feature branch (`feat/your-feature` or `fix/your-fix`).
2. Use [Conventional Commits](https://www.conventionalcommits.org/) for commit messages (e.g., `feat: add seat filter`, `fix: resolve checkout timer reset`).
3. Ensure `flutter analyze` and `flutter test` pass.
4. Submit a Pull Request with a clear description of the changes.

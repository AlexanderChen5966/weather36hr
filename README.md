# weather36hr

## About
Weather36hr is a Flutter MVVM sample targeting the CWA 今明36小時 forecast. The project emphasizes a clean repository-driven architecture, upcoming Dio networking integration, and resilient UI states so users always understand loading, empty, and error scenarios.

## Getting Started
1. Install Flutter (stable channel) and set up an iOS simulator via Xcode.
2. Run `flutter pub get` to install dependencies.
3. Launch the app with `flutter run`; additional features will arrive in later phases.

## Environment Setup
Refer to [docs/env-setup.md](docs/env-setup.md) for configuring `.env`, installing Dio + flutter_dotenv, and build-time configuration notes.

## Structure
```
lib/
  core/            # app-wide utilities and error definitions
  data/            # DTOs, remote services, repositories, mappers
  domain/          # pure models and repository contracts
  presentation/    # viewmodels, states, and UI widgets
```
docs/
  spec.md          # architecture and planning reference

Each empty directory contains a `.keep` placeholder until implementations land.

## Four UI States
- `Loading`: initial fetch or refresh in progress.
- `ContentReady`: forecast data is available for display.
- `EmptyResult`: normalized input produced no matching location.
- `Error`: typed errors for invalid input, network, parse, not found, or unknown failures.

## Docs Index
- `docs/spec.md`: project overview, requirements, architecture, and testing plan.
- `docs/env-setup.md`: environment configuration workflow.
- `docs/env-verify.md`: checklist to confirm .env and dependencies.

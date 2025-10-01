# Environment Verification Checklist

1. Run `bash scripts/install-deps.sh` to ensure Flutter, Dart, and package dependencies are ready for this project.
2. Confirm `pubspec.yaml` lists `.env` in the `flutter:` assets section so configuration loads at runtime.
3. Copy `.env.example` to `.env`, then fill in the CWA API base URL and key values.
4. Run `flutter run` and confirm the app builds successfully (runtime data loading arrives in a later phase).

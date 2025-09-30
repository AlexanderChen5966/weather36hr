# Environment Setup

## Development Workflow
1. Copy `.env.example` to `.env` and supply your `CWA_API_KEY`.
2. Ensure dependencies are installed by running `./scripts/install-deps.sh`.
3. Keep the `.env` file listed under `flutter: assets:` while developing to allow `flutter_dotenv` to load it.

```dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> bootstrap() async {
  await dotenv.load(fileName: '.env');
  final apiKey = dotenv.env['CWA_API_KEY'];
  // Pass `apiKey` into Dio configuration in a future phase.
}
```

## Flutter Asset Configuration (Development Only)
Add the `.env` file as an asset so it is bundled during development builds:

```yaml
flutter:
  uses-material-design: true
  assets:
    - .env
```

Remove this asset entry before production builds to avoid shipping secrets with the app bundle.

## Production Builds
Prefer compile-time environment defines for distributing builds:

- Single value: `flutter build ios --dart-define=CWA_API_KEY=real-key`
- From file: `flutter build ios --dart-define-from-file=prod.env.json`

Within the app, access values via `const String.fromEnvironment('CWA_API_KEY')` when the `.env` asset is not present.

## Additional Notes
- `.env` should remain untracked; confirm `.gitignore` includes it.
- Re-run `flutter pub get` after modifying `pubspec.yaml` assets.
- Keep secrets out of version control and CI logs.

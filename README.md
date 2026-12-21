# dnd_build_ai

A new Flutter project.

## Backend configuration

Login sends a JSON `POST` to `${API_BASE_URL}/login` with `email` and
`password`, then uses the JSON response to determine the signed-in user's
role and display name. The default backend URL is `http://10.0.2.2:8000` for
the Android emulator. Override it when running against a different host:

```sh
flutter run --dart-define=API_BASE_URL=http://localhost:8000
```

For a physical Android device, use the development machine's LAN IP instead of
`localhost`. Android permits cleartext HTTP only in debug builds.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

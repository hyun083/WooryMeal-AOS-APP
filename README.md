# woorymeal

Android app for WooryMeal service

## Configure the meal API

Create `meal-api.local.json` in the project root. Set `MEAL_API_URL` to the full
meal endpoint, including its path.

```json
{
  "MEAL_API_URL": "https://example.com/path/to/menu"
}
```

Android builds read the file automatically. Use the project's regular Run
button in Android Studio, or run these commands from the project root.

```sh
flutter run
flutter build appbundle
```

After editing the file, stop and run the app again. To override the endpoint for
a single run, pass `--dart-define=MEAL_API_URL=https://example.com/path/to/menu`.
Git ignores the local file. Deployment builds need their own copy of the
configuration. The compiled app contains the configured endpoint.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

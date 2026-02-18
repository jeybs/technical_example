# technical_test

Flutter technical test app that fetches and displays todo items from
`https://jsonplaceholder.typicode.com/todos`.

## Prerequisites

- Flutter SDK installed and available in your `PATH`
- Dart SDK compatible with this project (`sdk: ^3.10.8` in `pubspec.yaml`)
- Xcode (for iOS simulator, macOS only) and/or Android Studio + Android SDK

Verify your environment:

```bash
flutter doctor
```

## Run the app

1. Install dependencies:

```bash
flutter pub get
```

2. List available devices:

```bash
flutter devices
```

3. Start the app:

```bash
flutter run
```

If multiple devices are connected, run on a specific device:

```bash
flutter run -d <device-id>
```

- I've used flutter_bloc package for state management, 
- Ive' http package for network api call.

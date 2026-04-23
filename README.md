# Mealtime

A comprehensive Flutter application for meal planning, ordering, and food management. Mealtime provides users with a seamless platform to browse meals, place orders, and manage their dining preferences.

## Table of Contents

- [Features](#features)
- [Getting Started](#getting-started)
- [Project Structure](#project-structure)
- [Requirements](#requirements)
- [Installation](#installation)
- [Running the App](#running-the-app)
- [Building](#building)
- [Project Architecture](#project-architecture)
- [Dependencies](#dependencies)
- [Firebase Integration](#firebase-integration)
- [Contributing](#contributing)
- [License](#license)

## Features

- User authentication and account management
- Browse and search for meals and restaurants
- Meal ordering with real-time order tracking
- User profile management
- Meal history and favorites
- Responsive UI for multiple platforms (iOS, Android, Web, Windows, macOS, Linux)
- Cloud Firestore integration for data management
- Real-time updates and notifications

## Getting Started

### Requirements

- Flutter SDK: 3.0.0 or higher
- Dart: 2.17.0 or higher
- Java Development Kit (JDK) 11 or higher
- Xcode 13 or higher (for iOS development)
- Android Studio or Android SDK Tools (for Android development)

### Installation

1. Clone the repository:

   ```bash
   git clone <repository-url>
   cd mealtime
   ```

2. Get Flutter dependencies:

   ```bash
   flutter pub get
   ```

3. Configure Firebase:
   - Add your google-services.json file to android/app/
   - Add your GoogleService-Info.plist file to ios/Runner/
   - These files should NOT be committed to version control (already added to .gitignore)

### Running the App

1. List available devices/emulators:

   ```bash
   flutter devices
   ```

2. Run on a specific device:

   ```bash
   flutter run -d <device-id>
   ```

3. Run in debug mode:

   ```bash
   flutter run
   ```

4. Run with verbose output:
   ```bash
   flutter run -v
   ```

### Building

#### Android Build

1. Build AAB (Android App Bundle):

   ```bash
   flutter build appbundle
   ```

2. Build APK:

   ```bash
   flutter build apk
   ```

3. Build APK with specific flavor:
   ```bash
   flutter build apk --release
   ```

#### iOS Build

1. Build for physical device:

   ```bash
   flutter build ios
   ```

2. Build for simulator:
   ```bash
   flutter build ios --no-codesign
   ```

#### Web Build

```bash
flutter build web
```

#### Windows Build

```bash
flutter build windows
```

#### macOS Build

```bash
flutter build macos
```

#### Linux Build

```bash
flutter build linux
```

## Project Structure

```
mealtime/
|-- lib/
|   |-- main.dart              # Application entry point
|   |-- pages/                 # Screen pages
|   |-- widgets/               # Reusable widgets
|   |-- models/                # Data models
|   |-- services/              # Business logic and API services
|   |-- utils/                 # Utility functions and constants
|
|-- android/                   # Android native code
|-- ios/                       # iOS native code
|-- web/                       # Web platform files
|-- windows/                   # Windows platform files
|-- macos/                     # macOS platform files
|-- linux/                     # Linux platform files
|
|-- test/                      # Unit and widget tests
|-- pubspec.yaml               # Flutter dependencies
|-- analysis_options.yaml      # Dart analyzer configuration
|-- .gitignore                 # Git ignore file
```

## Project Architecture

The project follows a clean architecture pattern with separation of concerns:

- Pages: Handle UI and user interactions
- Widgets: Reusable UI components
- Services: Business logic and Firebase/API integration
- Models: Data structures and state management
- Utils: Helper functions and constants

## Dependencies

Key dependencies included in pubspec.yaml:

- firebase_core: Firebase core functionality
- firebase_auth: Firebase authentication
- cloud_firestore: Cloud database
- provider: State management
- http: HTTP requests
- intl: Internationalization
- flutter_localizations: Multi-language support

For a complete list, refer to pubspec.yaml

## Firebase Integration

Mealtime uses Firebase for backend services:

1. Firebase Authentication: User sign-up and login
2. Cloud Firestore: Real-time database for meals, orders, and user data
3. Firebase Storage: For meal images and user assets

### Setting Up Firebase

1. Create a Firebase project at https://firebase.google.com
2. Add Android and iOS apps to your Firebase project
3. Download configuration files
4. Place google-services.json in android/app/
5. Place GoogleService-Info.plist in ios/Runner/

## Development Workflow

1. Create a new branch for features:

   ```bash
   git checkout -b feature/your-feature-name
   ```

2. Make your changes and test:

   ```bash
   flutter test
   ```

3. Run code analysis:

   ```bash
   flutter analyze
   ```

4. Format code:

   ```bash
   flutter format lib/
   ```

5. Commit and push:

   ```bash
   git add .
   git commit -m "Add your commit message"
   git push origin feature/your-feature-name
   ```

6. Create a pull request for review

## Code Analysis

Run the Dart analyzer to check for issues:

```bash
flutter analyze
```

The analysis is configured in analysis_options.yaml

## Testing

Run unit tests:

```bash
flutter test
```

Run widget tests:

```bash
flutter test --verbose
```

## Troubleshooting

### Common Issues

1. Dependencies not updating:

   ```bash
   flutter clean
   flutter pub get
   ```

2. Build cache issues:

   ```bash
   flutter clean
   flutter pub cache clean
   ```

3. Android build errors:
   - Update Android SDK
   - Check Java version (should be 11+)
   - Clear Android build cache: `cd android && ./gradlew clean`

4. iOS build errors:
   - Run: `pod repo update`
   - Clean iOS build: `cd ios && rm -rf Pods Podfile.lock`

## Performance Optimization

- Use const constructors where possible
- Implement lazy loading for large lists
- Use ListView.builder for dynamic content
- Optimize images and assets
- Profile with Flutter DevTools

## Contributing

1. Follow the existing code style and conventions
2. Write meaningful commit messages
3. Test your changes thoroughly
4. Update documentation as needed
5. Submit pull requests for review

## License

This project is licensed under the MIT License - see LICENSE file for details.

## Support

For issues, questions, or suggestions, please open an issue in the repository or contact the development team.

## Additional Resources

- Flutter Documentation: https://docs.flutter.dev/
- Dart Documentation: https://dart.dev/guides
- Firebase Documentation: https://firebase.google.com/docs
- Flutter Best Practices: https://docs.flutter.dev/reference/best-practices

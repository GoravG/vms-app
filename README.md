# VMS App

A Flutter-based Visitor Management System application that supports multiple platforms including iOS, Android, web, and desktop.

## Prerequisites

Before building the app, ensure you have the following installed:

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (Latest stable version)
- [Dart SDK](https://dart.dev/get-dart)
- [Git](https://git-scm.com/downloads)
- For iOS development:
  - macOS
  - Xcode (latest version)
  - CocoaPods
- For Android development:
  - Android Studio
  - Android SDK
  - Java Development Kit (JDK)

## Environment Setup

1. Clone the repository:
   ```bash
   git clone https://github.com/GoravG/vms-app.git
   cd vms-app
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Configure environment:
   - The app uses different environment configurations located in the `config/` directory
   - Available configurations:
     - `env.development.json`
     - `env.staging.json`
     - `env.production.json`

### Environment Configuration & Overrides

The app uses a flexible configuration system that can be overridden in several ways:

1. **Using --dart-define**:
   ```bash
   # Override environment
   flutter run --dart-define=FLUTTER_ENV=production

   # Override API URL
   flutter run --dart-define=API_BASE_URL=http://custom-api.local:8080

   # Multiple overrides
   flutter run --dart-define=FLUTTER_ENV=staging --dart-define=API_BASE_URL=http://staging-api.com
   ```

2. **Using Environment Files**:
   - Modify the corresponding JSON file in `config/` directory:
     ```json
     {
       "API_BASE_URL": "http://your-custom-url.com",
       "FLUTTER_ENV": "development"
     }
     ```

3. **Command Line Examples**:
   ```bash
   # Run in development with custom API
   flutter run -d macos --dart-define=API_BASE_URL=http://localhost:3000

   # Run in production mode
   flutter run -d macos --dart-define=FLUTTER_ENV=production

   # Build for release with custom configuration
   flutter build macos --dart-define=FLUTTER_ENV=production --dart-define=API_BASE_URL=https://api.production.com
   ```

4. **Build-time Configuration**:
   For CI/CD pipelines or release builds:
   ```bash
   # Release build with production settings
   flutter build macos --release \
     --dart-define=FLUTTER_ENV=production \
     --dart-define=API_BASE_URL=https://api.production.com

   # Development build with local settings
   flutter build macos --debug \
     --dart-define=FLUTTER_ENV=development \
     --dart-define=API_BASE_URL=http://localhost:8080
   ```

Priority order of configuration:
1. Command-line arguments (--dart-define)
2. Environment configuration files
3. Default values in app_config.dart

## Building and Running

### Debug Mode

#### Running on macOS (Development)

1. Enable desktop support for Flutter (if not already enabled):
   ```bash
   flutter config --enable-macos-desktop
   ```

2. Ensure macOS is listed in supported devices:
   ```bash
   flutter devices
   ```

3. Run the app in development mode:
   ```bash
   # Run with development environment
   flutter run -d macos --dart-define=ENVIRONMENT=development

   # Or to explicitly choose a specific environment file:
   flutter run -d macos --dart-define=ENV_FILE=config/env.development.json
   ```

4. Hot Reload: Press `r` in the terminal while the app is running to hot reload changes
5. Hot Restart: Press `R` in the terminal for a full restart
6. Quit: Press `q` to quit the running application

Common debugging options:
```bash
# Run with verbose logging
flutter run -d macos -v

# Run with specific environment and network debugging
flutter run -d macos --dart-define=ENVIRONMENT=development --web-browser-flag="--auto-open-devtools-for-tabs"
```

#### Running on Other Platforms

For other platforms in debug mode, use:
```bash
flutter run
```

This will run the app in debug mode on the connected device/emulator.

### Release Mode

#### Android

Build APK:
```bash
flutter build apk --release
```

Build App Bundle:
```bash
flutter build appbundle --release
```

#### iOS

```bash
flutter build ios --release
```
Then archive and distribute using Xcode.

#### Web

```bash
flutter build web --release
```

#### Desktop (macOS/Windows/Linux)

```bash
# For macOS
flutter build macos --release

# For Windows
flutter build windows --release

# For Linux
flutter build linux --release
```

## Testing

Run tests:
```bash
flutter test
```

## Project Structure

```
lib/
├── config/        # Configuration files
├── pages/         # UI pages/screens
└── services/      # Business logic and services
```

## Troubleshooting

If you encounter any build issues:

1. Clean the project:
   ```bash
   flutter clean
   ```

2. Get dependencies again:
   ```bash
   flutter pub get
   ```

3. Ensure all environment configurations are properly set up in the `config/` directory.

## Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)

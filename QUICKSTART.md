# Quick Start Guide - Gym Management App

## Prerequisites Checklist

- [ ] Flutter SDK 3.7+ installed
- [ ] Dart 3.7+ installed
- [ ] Android Studio or VS Code with Flutter extensions
- [ ] Xcode (for macOS/iOS development)
- [ ] Git installed
- [ ] Firebase account (free tier is sufficient)

## Step-by-Step Setup

### 1. Verify Flutter Installation

```bash
flutter --version
flutter doctor
```

Ensure all required dependencies are installed.

### 2. Get the Project

```bash
# Navigate to your workspace
cd d:\work\gym-management

# Verify project structure
ls
```

### 3. Install Dependencies

```bash
# Install all packages
flutter pub get

# This will download all dependencies defined in pubspec.yaml
```

Expected output: "Got dependencies!"

### 4. Firebase Setup (Required)

#### 4.1. Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add Project"
3. Enter project name: "Gym Management"
4. Disable Google Analytics (optional)
5. Click "Create Project"

#### 4.2. Add Android App

1. In Firebase Console, click "Add app" → Android icon
2. Enter package name: `com.gymmanagement.gym_management`
3. Click "Register app"
4. Download `google-services.json`
5. Place it in: `android/app/google-services.json`

#### 4.3. Add iOS App (macOS only)

1. Click "Add app" → iOS icon
2. Enter bundle ID: `com.gymmanagement.gymManagement`
3. Click "Register app"
4. Download `GoogleService-Info.plist`
5. Place it in: `ios/Runner/GoogleService-Info.plist`

#### 4.4. Enable Firebase Authentication

1. In Firebase Console → Authentication
2. Click "Get Started"
3. Enable "Email/Password" sign-in method
4. Save

### 5. Update API Configuration

Edit `lib/core/constants/api_constants.dart`:

```dart
static const String baseUrl = 'YOUR_API_BASE_URL';
```

Replace with your actual backend API URL. For testing, you can use:

```dart
static const String baseUrl = 'https://api.example.com/v1';
```

### 6. Run the App

#### For Android

```bash
# List available devices
flutter devices

# Run on connected device or emulator
flutter run
```

#### For iOS (macOS only)

```bash
# Open iOS simulator
open -a Simulator

# Run on simulator
flutter run
```

#### For Web (Development)

```bash
flutter run -d chrome
```

### 7. Hot Reload & Hot Restart

While app is running:
- Press `r` for hot reload (quick UI updates)
- Press `R` for hot restart (full restart)
- Press `q` to quit

## Project Structure Overview

```
gym-management/
├── lib/
│   ├── core/              # Core functionality
│   │   ├── constants/     # All constants
│   │   ├── error/         # Error handling
│   │   ├── network/       # Network utilities
│   │   ├── theme/         # App theming
│   │   └── utils/         # Utilities
│   ├── config/            # Configuration
│   │   ├── injection/     # Dependency injection
│   │   └── routes/        # Navigation routes
│   ├── features/          # Feature modules
│   │   ├── auth/
│   │   ├── dashboard/
│   │   ├── members/
│   │   ├── attendance/
│   │   └── ...
│   └── main.dart          # Entry point
├── android/               # Android specific files
├── ios/                   # iOS specific files
├── test/                  # Test files
└── assets/                # Images, fonts, etc.
```

## Common Commands

### Development

```bash
# Run in debug mode
flutter run

# Run in release mode
flutter run --release

# Run with specific device
flutter run -d device_id

# Clean build files
flutter clean

# Get dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade
```

### Building

```bash
# Build Android APK (Debug)
flutter build apk --debug

# Build Android APK (Release)
flutter build apk --release

# Build Android App Bundle
flutter build appbundle --release

# Build iOS
flutter build ios --release
```

### Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run specific test file
flutter test test/features/members/member_bloc_test.dart
```

### Code Generation

```bash
# Generate code for injectable, hive, etc.
flutter pub run build_runner build

# Watch mode (auto-generate on file changes)
flutter pub run build_runner watch

# Delete conflicting outputs
flutter pub run build_runner build --delete-conflicting-outputs
```

## Troubleshooting

### Issue: Dependencies not installing

```bash
flutter clean
flutter pub cache repair
flutter pub get
```

### Issue: iOS build fails

```bash
cd ios
pod install
cd ..
flutter clean
flutter run
```

### Issue: Android build fails

```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter run
```

### Issue: "Waiting for another flutter command to release the startup lock"

```bash
# Windows
del %LOCALAPPDATA%\flutter_console_logs\flutter.log.lck

# macOS/Linux
rm ~/flutter_console_logs/flutter.log.lck
```

### Issue: Hot reload not working

Press `R` for hot restart instead of `r`

## Development Workflow

### Adding a New Feature

1. **Create feature structure**
   ```bash
   mkdir -p lib/features/new_feature/data/datasources
   mkdir -p lib/features/new_feature/data/models
   mkdir -p lib/features/new_feature/data/repositories
   mkdir -p lib/features/new_feature/domain/entities
   mkdir -p lib/features/new_feature/domain/repositories
   mkdir -p lib/features/new_feature/domain/usecases
   mkdir -p lib/features/new_feature/presentation/bloc
   mkdir -p lib/features/new_feature/presentation/pages
   mkdir -p lib/features/new_feature/presentation/widgets
   ```

2. **Define domain layer**
   - Create entity in `domain/entities/`
   - Create repository interface in `domain/repositories/`
   - Create use case in `domain/usecases/`

3. **Implement data layer**
   - Create model in `data/models/`
   - Create data source in `data/datasources/`
   - Implement repository in `data/repositories/`

4. **Build presentation layer**
   - Create BLoC in `presentation/bloc/`
   - Create pages in `presentation/pages/`
   - Create widgets in `presentation/widgets/`

5. **Register dependencies**
   - Update `lib/config/injection/injection_container.dart`

6. **Add routes**
   - Update `lib/config/routes/app_routes.dart`

7. **Write tests**
   - Create test files in `test/features/new_feature/`

## Testing Strategy

### Unit Tests
Test business logic and use cases
```bash
flutter test test/features/members/domain/usecases/
```

### Widget Tests
Test individual widgets
```bash
flutter test test/features/members/presentation/widgets/
```

### Integration Tests
Test feature flows
```bash
flutter test integration_test/
```

## Code Quality

### Run linter

```bash
flutter analyze
```

### Format code

```bash
flutter format lib/
```

### Generate documentation

```bash
dartdoc
```

## Next Steps

1. **Implement Authentication** - Start with login/register screens
2. **Build Dashboard** - Create the main dashboard UI
3. **Develop Members Module** - Complete CRUD operations
4. **Add Other Features** - Follow the architecture pattern
5. **Write Tests** - Ensure code quality
6. **Deploy** - Build and release to stores

## Useful Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Documentation](https://dart.dev/guides)
- [Firebase Documentation](https://firebase.google.com/docs)
- [BLoC Pattern](https://bloclibrary.dev/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

## Support

For issues, refer to:
- [ARCHITECTURE.md](ARCHITECTURE.md) - Architecture details
- [FEATURES.md](FEATURES.md) - Feature specifications
- [README.md](README.md) - Main documentation

## Checklist for First Run

- [ ] Flutter installed and verified
- [ ] Dependencies installed (`flutter pub get`)
- [ ] Firebase project created
- [ ] `google-services.json` added (Android)
- [ ] `GoogleService-Info.plist` added (iOS)
- [ ] API base URL configured
- [ ] App runs successfully
- [ ] Hot reload working

Congratulations! You're ready to start developing the Gym Management App.

# Gym Management App

A comprehensive Flutter application for managing gym operations, built for both Android and iOS platforms.

## Overview

This app provides a complete gym management solution with features for managing members, trainers, classes, attendance, payments, and generating reports. Built using Clean Architecture principles with BLoC pattern for state management.

## Key Features

- **Authentication & Authorization** - Firebase Auth, Biometric login, Role-based access
- **Member Management** - Complete CRUD operations, profile management
- **Membership Plans** - Various subscription plans with auto-renewal
- **Attendance Tracking** - QR code check-in/out, history tracking
- **Trainer Management** - Trainer profiles, schedules, assignments
- **Payment Management** - Payment collection, history, reminders
- **Class Scheduling** - Class creation, enrollment, calendar view
- **Dashboard & Analytics** - Revenue charts, member statistics
- **Reports** - PDF generation for various reports
- **Push Notifications** - Payment reminders, membership expiry alerts

## Architecture

This project follows **Clean Architecture** with three main layers:

### 1. Presentation Layer
- UI components (Widgets, Pages)
- State management using BLoC pattern
- User interaction handling

### 2. Domain Layer
- Business entities
- Use cases
- Repository interfaces
- Framework independent

### 3. Data Layer
- Repository implementations
- Remote API data sources
- Local database data sources
- Data models with JSON serialization

For detailed architecture documentation, see [ARCHITECTURE.md](ARCHITECTURE.md)

## Project Structure

```
lib/
├── core/                      # Shared functionality
│   ├── constants/            # App constants
│   ├── error/                # Error handling
│   ├── network/              # Network utilities
│   ├── theme/                # App theming
│   ├── utils/                # Utility classes
│   └── widgets/              # Reusable widgets
├── config/                    # Configuration
│   ├── routes/               # Navigation
│   └── injection/            # Dependency injection
├── features/                  # Feature modules
│   ├── auth/                 # Authentication
│   ├── dashboard/            # Dashboard
│   ├── members/              # Member management
│   ├── membership/           # Membership plans
│   ├── attendance/           # Attendance tracking
│   ├── trainers/             # Trainer management
│   ├── payments/             # Payment management
│   └── classes/              # Class scheduling
└── main.dart                 # App entry point
```

## Technology Stack

### Core
- Flutter SDK 3.7+
- Dart 3.7+

### Key Packages
- **State Management**: flutter_bloc, equatable
- **Dependency Injection**: get_it, injectable
- **Networking**: dio, connectivity_plus
- **Local Storage**: sqflite, hive, shared_preferences
- **Backend**: Firebase (Auth, Messaging, Core)
- **UI**: google_fonts, flutter_svg, cached_network_image
- **Charts**: fl_chart
- **QR Code**: qr_flutter, qr_code_scanner
- **PDF**: pdf, printing
- **Utilities**: intl, dartz, uuid

## Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Android Studio / VS Code
- Xcode (for iOS development)
- Firebase account

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd gym-management
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Configure Firebase**
   - Create a Firebase project
   - Add Android and iOS apps
   - Download configuration files
   - Place `google-services.json` in `android/app/`
   - Place `GoogleService-Info.plist` in `ios/Runner/`

4. **Generate code** (when needed)
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

5. **Run the app**
```bash
flutter run
```

## Development

### Adding a New Feature

1. Create feature folder structure:
```
features/new_feature/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── bloc/
    ├── pages/
    └── widgets/
```

2. Define entities and repository interface in domain layer
3. Implement data sources, models, and repository in data layer
4. Create BLoC for state management in presentation layer
5. Build UI components
6. Register dependencies in injection_container.dart
7. Write tests

### Code Generation

Run this command when you modify:
- Hive type adapters
- Injectable dependencies
- JSON serialization

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Testing

### Run all tests
```bash
flutter test
```

### Run specific test file
```bash
flutter test test/features/members/member_bloc_test.dart
```

### Generate coverage
```bash
flutter test --coverage
```

## Building

### Android
```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# App Bundle (for Play Store)
flutter build appbundle --release
```

### iOS
```bash
# Debug
flutter build ios --debug

# Release
flutter build ios --release
```

## Configuration

### API Configuration
Update API base URL in:
```
lib/core/constants/api_constants.dart
```

### App Constants
Modify app-wide settings in:
```
lib/core/constants/app_constants.dart
```

### Theme
Customize app theme in:
```
lib/core/theme/app_theme.dart
lib/core/theme/app_colors.dart
```

## Design Patterns

- **Repository Pattern** - Data source abstraction
- **BLoC Pattern** - State management
- **Singleton Pattern** - Service instances
- **Factory Pattern** - Object creation
- **Dependency Injection** - Loose coupling

## Performance Considerations

- Image caching and lazy loading
- Database indexing for queries
- Pagination for large lists
- Efficient state management
- Request caching
- Offline support

## Security

- Encrypted storage for sensitive data
- HTTPS for all API calls
- JWT token-based authentication
- Biometric authentication support
- Input validation
- Secure session management

## Contributing

1. Follow the established architecture patterns
2. Write unit tests for new features
3. Update documentation
4. Follow Dart style guide
5. Use meaningful commit messages

## Roadmap

- [ ] Implement all feature modules
- [ ] Add comprehensive unit tests
- [ ] Integrate payment gateway
- [ ] Add offline sync capability
- [ ] Implement advanced analytics
- [ ] Multi-language support
- [ ] Equipment maintenance tracking
- [ ] Diet plan management
- [ ] Workout plan builder

## Support

For issues and feature requests, please create an issue in the repository.

## License

[Your License Here]

---

**Built with Flutter for Android & iOS**

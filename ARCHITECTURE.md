# Gym Management App - Architecture Documentation

## Overview
This Flutter application follows **Clean Architecture** principles with **BLoC** pattern for state management, ensuring scalability, testability, and maintainability for both Android and iOS platforms.

## Architecture Layers

```
┌─────────────────────────────────────────────────────────┐
│                   PRESENTATION LAYER                     │
│  ┌─────────────┐  ┌──────────┐  ┌──────────────────┐   │
│  │   Widgets   │  │  Pages   │  │  BLoC (State)    │   │
│  └─────────────┘  └──────────┘  └──────────────────┘   │
└─────────────────────────────────────────────────────────┘
                          ↓ ↑
┌─────────────────────────────────────────────────────────┐
│                    DOMAIN LAYER                          │
│  ┌─────────────┐  ┌──────────┐  ┌──────────────────┐   │
│  │  Entities   │  │ Use Cases│  │   Repositories   │   │
│  │             │  │          │  │   (Interfaces)   │   │
│  └─────────────┘  └──────────┘  └──────────────────┘   │
└─────────────────────────────────────────────────────────┘
                          ↓ ↑
┌─────────────────────────────────────────────────────────┐
│                     DATA LAYER                           │
│  ┌─────────────┐  ┌──────────┐  ┌──────────────────┐   │
│  │   Models    │  │Repository│  │   Data Sources   │   │
│  │             │  │   Impl   │  │  (Remote/Local)  │   │
│  └─────────────┘  └──────────┘  └──────────────────┘   │
└─────────────────────────────────────────────────────────┘
```

## Project Structure

```
lib/
├── core/                          # Core functionality shared across features
│   ├── constants/                 # App-wide constants
│   │   ├── api_constants.dart
│   │   ├── app_constants.dart
│   │   └── storage_constants.dart
│   ├── error/                     # Error handling
│   │   ├── exceptions.dart
│   │   └── failures.dart
│   ├── network/                   # Network related utilities
│   │   ├── api_client.dart
│   │   └── network_info.dart
│   ├── theme/                     # App theming
│   │   ├── app_theme.dart
│   │   ├── app_colors.dart
│   │   └── text_styles.dart
│   ├── utils/                     # Utility classes
│   │   ├── date_formatter.dart
│   │   ├── validators.dart
│   │   └── currency_formatter.dart
│   └── widgets/                   # Reusable widgets
│       ├── custom_button.dart
│       ├── custom_text_field.dart
│       └── loading_widget.dart
│
├── config/                        # Configuration files
│   ├── routes/                    # Navigation & routing
│   │   ├── app_routes.dart
│   │   └── route_generator.dart
│   └── injection/                 # Dependency injection
│       └── injection_container.dart
│
├── data/                          # Global data layer (if needed)
│   ├── datasources/
│   ├── models/
│   └── repositories/
│
├── domain/                        # Global domain layer (if needed)
│   ├── entities/
│   ├── repositories/
│   └── usecases/
│
├── features/                      # Feature modules
│   │
│   ├── auth/                      # Authentication feature
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   ├── auth_local_datasource.dart
│   │   │   │   └── auth_remote_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── user_model.dart
│   │   │   └── repositories/
│   │   │       └── auth_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── user.dart
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository.dart
│   │   │   └── usecases/
│   │   │       ├── login_usecase.dart
│   │   │       ├── logout_usecase.dart
│   │   │       └── register_usecase.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── auth_bloc.dart
│   │       │   ├── auth_event.dart
│   │       │   └── auth_state.dart
│   │       ├── pages/
│   │       │   ├── login_page.dart
│   │       │   └── register_page.dart
│   │       └── widgets/
│   │           └── auth_form_widget.dart
│   │
│   ├── dashboard/                 # Dashboard feature
│   │   └── presentation/
│   │       ├── bloc/
│   │       ├── pages/
│   │       │   └── dashboard_page.dart
│   │       └── widgets/
│   │           ├── stats_card.dart
│   │           └── quick_actions.dart
│   │
│   ├── members/                   # Member management
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   ├── models/
│   │   │   │   └── member_model.dart
│   │   │   └── repositories/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── member.dart
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   │       ├── add_member_usecase.dart
│   │   │       ├── get_members_usecase.dart
│   │   │       ├── update_member_usecase.dart
│   │   │       └── delete_member_usecase.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       ├── pages/
│   │       │   ├── members_list_page.dart
│   │       │   ├── member_detail_page.dart
│   │       │   └── add_edit_member_page.dart
│   │       └── widgets/
│   │
│   ├── membership/                # Membership plans
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── attendance/                # Attendance tracking
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── trainers/                  # Trainer management
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── payments/                  # Payment management
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   └── classes/                   # Class scheduling
│       ├── data/
│       ├── domain/
│       └── presentation/
│
└── main.dart                      # App entry point

assets/
├── images/                        # Image assets
└── fonts/                         # Custom fonts
```

## Core Principles

### 1. Clean Architecture Layers

#### **Presentation Layer**
- Contains UI components (Widgets, Pages)
- Manages state using BLoC pattern
- No business logic
- Depends on Domain layer

**Responsibilities:**
- Display data
- Handle user interactions
- Dispatch events to BLoC
- React to state changes

#### **Domain Layer**
- Business logic and rules
- Entities (business objects)
- Use Cases (business operations)
- Repository interfaces
- Framework independent
- No dependencies on other layers

**Responsibilities:**
- Define business entities
- Define business rules
- Define repository contracts
- Execute use cases

#### **Data Layer**
- Repository implementations
- Data sources (Remote API, Local DB)
- Data models (with JSON serialization)
- Depends on Domain layer

**Responsibilities:**
- Fetch data from sources
- Cache data locally
- Convert models to entities
- Handle data errors

### 2. Dependency Rule
Dependencies flow inward:
```
Presentation → Domain ← Data
```
- Presentation depends on Domain
- Data depends on Domain
- Domain depends on nothing (pure Dart)

### 3. State Management (BLoC Pattern)

```dart
// Event
abstract class MemberEvent {}
class LoadMembers extends MemberEvent {}

// State
abstract class MemberState {}
class MemberLoading extends MemberState {}
class MemberLoaded extends MemberState {
  final List<Member> members;
}
class MemberError extends MemberState {
  final String message;
}

// BLoC
class MemberBloc extends Bloc<MemberEvent, MemberState> {
  final GetMembersUseCase getMembersUseCase;

  MemberBloc(this.getMembersUseCase) : super(MemberInitial()) {
    on<LoadMembers>(_onLoadMembers);
  }
}
```

### 4. Dependency Injection

Using **GetIt** with **Injectable** for DI:

```dart
@module
abstract class AppModule {
  @lazySingleton
  Dio get dio => Dio();

  @lazySingleton
  SharedPreferences get prefs => SharedPreferences.getInstance();
}

// Auto-generated registration
@injectable
class MemberRepository {
  final MemberRemoteDataSource remoteDataSource;

  MemberRepository(this.remoteDataSource);
}
```

### 5. Error Handling

Using **Dartz** for functional error handling:

```dart
// Failures (Domain)
abstract class Failure {
  final String message;
  Failure(this.message);
}

class ServerFailure extends Failure {
  ServerFailure(super.message);
}

// Repository returns Either<Failure, Data>
Future<Either<Failure, List<Member>>> getMembers();

// Usage in BLoC
final result = await getMembersUseCase();
result.fold(
  (failure) => emit(MemberError(failure.message)),
  (members) => emit(MemberLoaded(members)),
);
```

## Key Features

### 1. **Authentication & Authorization**
- Firebase Authentication
- Local auth (Biometric)
- Role-based access (Admin, Trainer, Member)
- Secure token storage

### 2. **Member Management**
- CRUD operations for members
- Profile pictures
- Personal information
- Emergency contacts
- Medical history

### 3. **Membership Plans**
- Various plans (Monthly, Quarterly, Annual)
- Plan features and pricing
- Plan activation/renewal
- Expiry notifications

### 4. **Attendance Tracking**
- QR code check-in/out
- Manual attendance
- Attendance history
- Reports and analytics

### 5. **Trainer Management**
- Trainer profiles
- Specializations
- Schedule management
- Performance tracking

### 6. **Payment Management**
- Payment collection
- Payment history
- Due reminders
- Multiple payment methods
- Receipt generation

### 7. **Class Scheduling**
- Class creation
- Trainer assignment
- Member enrollment
- Calendar view
- Push notifications

### 8. **Dashboard & Analytics**
- Revenue analytics
- Member growth charts
- Attendance statistics
- Trainer performance
- Equipment maintenance

### 9. **Reports**
- Member reports
- Financial reports
- Attendance reports
- PDF export

### 10. **Push Notifications**
- Payment reminders
- Class updates
- Membership expiry alerts
- Promotional messages

## Technology Stack

### **Core**
- Flutter SDK (latest stable)
- Dart 3.7+

### **State Management**
- flutter_bloc (BLoC pattern)
- equatable (Value equality)

### **Dependency Injection**
- get_it (Service locator)
- injectable (Code generation)

### **Networking**
- dio (HTTP client)
- connectivity_plus (Network status)

### **Local Storage**
- sqflite (SQL database)
- hive (NoSQL database)
- shared_preferences (Key-value storage)
- flutter_secure_storage (Encrypted storage)

### **Backend Services**
- Firebase Core
- Firebase Auth
- Firebase Messaging
- Firebase Cloud Firestore (optional)

### **UI/UX**
- google_fonts
- flutter_svg
- cached_network_image
- fl_chart (Charts)
- table_calendar

### **Utilities**
- intl (Internationalization)
- dartz (Functional programming)
- uuid (Unique IDs)

### **Testing**
- mockito (Mocking)
- bloc_test (BLoC testing)
- flutter_test

## Design Patterns Used

1. **Repository Pattern** - Abstract data sources
2. **BLoC Pattern** - State management
3. **Singleton Pattern** - Service instances
4. **Factory Pattern** - Object creation
5. **Observer Pattern** - State observation
6. **Dependency Injection** - Loose coupling
7. **Either/Result Pattern** - Error handling

## API Integration

### Base API Configuration
```dart
class ApiConstants {
  static const String baseUrl = 'https://api.gymmanagement.com/v1';
  static const String loginEndpoint = '/auth/login';
  static const String membersEndpoint = '/members';
  static const String paymentsEndpoint = '/payments';
  // ... more endpoints
}
```

### API Client Setup
```dart
@lazySingleton
class ApiClient {
  final Dio dio;

  ApiClient(this.dio) {
    dio.options.baseUrl = ApiConstants.baseUrl;
    dio.options.connectTimeout = Duration(seconds: 30);
    dio.interceptors.add(AuthInterceptor());
    dio.interceptors.add(LoggingInterceptor());
  }
}
```

## Database Schema (Local)

### Members Table
```sql
CREATE TABLE members (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT UNIQUE,
  phone TEXT,
  photo_url TEXT,
  date_of_birth TEXT,
  gender TEXT,
  address TEXT,
  emergency_contact TEXT,
  membership_id TEXT,
  created_at TEXT,
  updated_at TEXT
);
```

### Attendance Table
```sql
CREATE TABLE attendance (
  id TEXT PRIMARY KEY,
  member_id TEXT,
  check_in_time TEXT,
  check_out_time TEXT,
  date TEXT,
  FOREIGN KEY (member_id) REFERENCES members(id)
);
```

## Security Considerations

1. **Authentication**
   - JWT token-based authentication
   - Secure token storage using flutter_secure_storage
   - Auto token refresh

2. **Data Encryption**
   - Sensitive data encrypted at rest
   - HTTPS for all API calls
   - Certificate pinning (optional)

3. **Local Storage**
   - User credentials encrypted
   - Biometric authentication
   - Session management

4. **API Security**
   - API key rotation
   - Rate limiting
   - Input validation

## Performance Optimization

1. **Image Optimization**
   - Cached network images
   - Image compression
   - Lazy loading

2. **Database**
   - Indexed queries
   - Batch operations
   - Data pagination

3. **State Management**
   - Efficient rebuilds
   - State persistence
   - Memory management

4. **Network**
   - Request caching
   - Retry mechanisms
   - Offline support

## Testing Strategy

### Unit Tests
- Use Cases testing
- Repository testing
- Utility functions

### Widget Tests
- Individual widget testing
- Widget interaction testing

### Integration Tests
- Feature flow testing
- API integration testing

### BLoC Tests
- Event handling
- State emission
- Business logic

## Deployment

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## Getting Started

1. **Install dependencies:**
```bash
flutter pub get
```

2. **Generate code:**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. **Run the app:**
```bash
flutter run
```

## Next Steps

1. Set up Firebase project
2. Configure API endpoints
3. Implement authentication flow
4. Build core features
5. Add unit tests
6. Integrate payment gateway
7. Deploy to stores

## Contributing

Follow the established architecture patterns when adding new features:
1. Create feature folder with data/domain/presentation structure
2. Define entities and use cases
3. Implement repository pattern
4. Create BLoC for state management
5. Build UI components
6. Write tests

## License

[Your License Here]

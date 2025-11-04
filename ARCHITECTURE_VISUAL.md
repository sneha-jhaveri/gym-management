# Visual Architecture Guide - Gym Management App

## Architecture Overview Diagram

```
┌─────────────────────────────────────────────────────────────────────────┐
│                         GYM MANAGEMENT APP                              │
│                      (Android & iOS - Flutter)                          │
└─────────────────────────────────────────────────────────────────────────┘
                                   │
                    ┌──────────────┴──────────────┐
                    │                             │
          ┌─────────▼─────────┐         ┌────────▼────────┐
          │   PRESENTATION    │         │      CONFIG     │
          │      LAYER        │         │    LAYER        │
          └───────┬───────────┘         └────────┬────────┘
                  │                              │
          ┌───────▼───────────┐         ┌────────▼────────┐
          │   Pages/Widgets   │         │   DI Container  │
          │   BLoC (State)    │         │   Routes        │
          └───────┬───────────┘         └─────────────────┘
                  │
                  │ Events/States
                  │
          ┌───────▼───────────┐
          │   DOMAIN LAYER    │ ◄─── Pure Business Logic
          │  (Core Business)  │      (No Framework Dependencies)
          └───────┬───────────┘
                  │
          ┌───────┼───────────┬─────────────┐
          │       │           │             │
    ┌─────▼───┐ ┌▼─────┐ ┌───▼────────┐ ┌──▼──────┐
    │Entities │ │Use   │ │Repository  │ │Business │
    │         │ │Cases │ │Interfaces  │ │Rules    │
    └─────────┘ └──────┘ └────────────┘ └─────────┘
                  │
                  │ Repository Contract
                  │
          ┌───────▼───────────┐
          │    DATA LAYER     │ ◄─── Data Management
          │  (Implementation) │
          └───────┬───────────┘
                  │
          ┌───────┼───────────┬─────────────┐
          │       │           │             │
    ┌─────▼───┐ ┌▼─────────┐ ┌▼──────────┐ ┌▼─────────┐
    │Models   │ │Repository│ │Remote     │ │Local     │
    │(JSON)   │ │Impl      │ │DataSource │ │DataSource│
    └─────────┘ └──────────┘ └─────┬─────┘ └────┬─────┘
                                    │            │
                            ┌───────▼──────┐ ┌───▼─────┐
                            │  REST API    │ │ SQLite  │
                            │  (Dio)       │ │ Hive    │
                            └──────────────┘ └─────────┘
```

## Feature Module Structure

```
features/
└── [feature_name]/
    │
    ├── data/                          DATA LAYER
    │   ├── datasources/
    │   │   ├── [feature]_remote_datasource.dart
    │   │   └── [feature]_local_datasource.dart
    │   ├── models/
    │   │   └── [feature]_model.dart   (JSON serialization)
    │   └── repositories/
    │       └── [feature]_repository_impl.dart
    │
    ├── domain/                        DOMAIN LAYER
    │   ├── entities/
    │   │   └── [feature]_entity.dart  (Pure Dart objects)
    │   ├── repositories/
    │   │   └── [feature]_repository.dart (Interface)
    │   └── usecases/
    │       ├── get_[feature]_usecase.dart
    │       ├── add_[feature]_usecase.dart
    │       ├── update_[feature]_usecase.dart
    │       └── delete_[feature]_usecase.dart
    │
    └── presentation/                  PRESENTATION LAYER
        ├── bloc/
        │   ├── [feature]_bloc.dart
        │   ├── [feature]_event.dart
        │   └── [feature]_state.dart
        ├── pages/
        │   ├── [feature]_list_page.dart
        │   ├── [feature]_detail_page.dart
        │   └── add_edit_[feature]_page.dart
        └── widgets/
            ├── [feature]_card.dart
            └── [feature]_form.dart
```

## Data Flow Diagram

```
┌─────────┐                ┌──────────┐               ┌──────────┐
│  USER   │───Interaction──▶│   UI     │               │  BLoC    │
│ ACTION  │                │ (Widget) │◄─────State────│ (State   │
└─────────┘                └────┬─────┘               │ Manager) │
                                │                     └────┬─────┘
                                │                          │
                                │ Event                    │ Call UseCase
                                └─────────────────────────▶│
                                                           │
                                                    ┌──────▼──────┐
                                                    │  Use Case   │
                                                    │  (Business  │
                                                    │   Logic)    │
                                                    └──────┬──────┘
                                                           │
                                                           │ Repository Call
                                                           │
                                                    ┌──────▼──────┐
                                                    │ Repository  │
                                                    │    Impl     │
                                                    └──────┬──────┘
                                                           │
                                    ┌──────────────────────┼──────────────────────┐
                                    │                      │                      │
                             ┌──────▼──────┐       ┌──────▼──────┐       ┌──────▼──────┐
                             │   Remote    │       │    Local    │       │   Network   │
                             │ DataSource  │       │ DataSource  │       │    Info     │
                             └──────┬──────┘       └──────┬──────┘       └─────────────┘
                                    │                     │
                             ┌──────▼──────┐       ┌──────▼──────┐
                             │  API Call   │       │   Cache/DB  │
                             │    (Dio)    │       │(Hive/SQLite)│
                             └──────┬──────┘       └──────┬──────┘
                                    │                     │
                                    │ Model               │ Model
                                    │                     │
                                    └─────────┬───────────┘
                                              │
                                              │ Convert to Entity
                                              │
                                    ┌─────────▼─────────┐
                                    │  Domain Entity    │
                                    │ (Business Object) │
                                    └───────────────────┘
```

## BLoC Pattern Flow

```
┌────────────────────────────────────────────────────────────────────┐
│                          BLoC PATTERN                              │
└────────────────────────────────────────────────────────────────────┘

    ┌───────────┐           ┌──────────┐           ┌───────────┐
    │  Widget   │──Event───▶│   BLoC   │──State───▶│  Widget   │
    │  (Input)  │           │          │           │ (Output)  │
    └───────────┘           └────┬─────┘           └───────────┘
                                 │
                                 │ Calls
                                 │
                          ┌──────▼──────┐
                          │  Use Case   │
                          └──────┬──────┘
                                 │
                                 │ Returns Either<Failure, Data>
                                 │
                          ┌──────▼──────┐
                          │ Repository  │
                          └─────────────┘


Example Flow:

1. User taps "Load Members" button
   Widget dispatches: LoadMembers event

2. BLoC receives LoadMembers event
   - Emits: MemberLoading state (shows loading spinner)
   - Calls: GetMembersUseCase

3. UseCase executes business logic
   - Calls: MemberRepository.getMembers()

4. Repository fetches data
   - Checks: Network connectivity
   - If online: Fetch from Remote DataSource
   - If offline: Fetch from Local DataSource
   - Returns: Either<Failure, List<Member>>

5. BLoC receives result
   - Success: Emits MemberLoaded(members) state
   - Failure: Emits MemberError(message) state

6. Widget rebuilds based on state
   - MemberLoading: Shows CircularProgressIndicator
   - MemberLoaded: Displays list of members
   - MemberError: Shows error message
```

## Dependency Injection Flow

```
┌────────────────────────────────────────────────────────────────────┐
│                    DEPENDENCY INJECTION (GetIt)                    │
└────────────────────────────────────────────────────────────────────┘

main.dart
   │
   │ await initializeDependencies()
   │
   ▼
injection_container.dart
   │
   ├─▶ Register External Dependencies
   │   ├── SharedPreferences
   │   ├── Dio (HTTP Client)
   │   └── Connectivity
   │
   ├─▶ Register Core Services
   │   ├── NetworkInfo
   │   └── API Client
   │
   ├─▶ Register Feature: Members
   │   ├── MemberRemoteDataSource
   │   ├── MemberLocalDataSource
   │   ├── MemberRepository
   │   ├── GetMembersUseCase
   │   └── MemberBloc (Factory)
   │
   ├─▶ Register Feature: Auth
   │   └── ...
   │
   └─▶ Register Feature: Payments
       └── ...

Usage in Widget:

    final memberBloc = sl<MemberBloc>();  // Get from service locator

    BlocProvider(
      create: (_) => memberBloc,
      child: MembersPage(),
    )
```

## Error Handling Pattern

```
┌────────────────────────────────────────────────────────────────────┐
│                        ERROR HANDLING                              │
└────────────────────────────────────────────────────────────────────┘

DATA LAYER                  DOMAIN LAYER                PRESENTATION
   │                            │                            │
   │ Exception                  │ Failure                   │ State
   │                            │                            │
   ├─ ServerException          ├─ ServerFailure            ├─ ErrorState
   ├─ CacheException           ├─ CacheFailure             │
   ├─ NetworkException         ├─ NetworkFailure           │
   └─ AuthException            └─ AuthFailure              │
   │                            │                            │
   │ try-catch                  │ Either<L,R>               │ Build UI
   │                            │                            │
   ▼                            ▼                            ▼

Repository Impl:
  try {
    final data = await remoteDataSource.getData();
    return Right(data);  // Success
  } on ServerException catch (e) {
    return Left(ServerFailure(e.message));  // Failure
  }

BLoC:
  final result = await useCase();
  result.fold(
    (failure) => emit(ErrorState(failure.message)),
    (data) => emit(LoadedState(data)),
  );
```

## Feature: Members - Complete Flow

```
┌────────────────────────────────────────────────────────────────────┐
│                    MEMBERS FEATURE FLOW                            │
└────────────────────────────────────────────────────────────────────┘

members_list_page.dart (UI)
   │
   │ User Action: Load Members
   │
   ▼
member_bloc.dart (State Management)
   │
   │ Event: LoadMembers
   │ State: MemberLoading → MemberLoaded/MemberError
   │
   ▼
get_members_usecase.dart (Business Logic)
   │
   │ Execute: Validate, Apply rules
   │
   ▼
member_repository.dart (Interface)
   │
   │ Contract: getMembers() → Either<Failure, List<Member>>
   │
   ▼
member_repository_impl.dart (Implementation)
   │
   │ Check: Network connectivity
   │
   ├─────────────────┬─────────────────┐
   │                 │                 │
   │ Online          │ Offline         │
   │                 │                 │
   ▼                 ▼                 │
member_remote_     member_local_      │
datasource.dart    datasource.dart    │
   │                 │                 │
   │ API Call        │ DB Query        │
   │ (Dio)           │ (SQLite/Hive)   │
   │                 │                 │
   ▼                 ▼                 │
member_model.dart  member_model.dart  │
   │                 │                 │
   │ JSON→Model      │ Map→Model       │
   │                 │                 │
   └─────────┬───────┘                 │
             │                         │
             │ Model→Entity            │
             │                         │
             ▼                         │
        Member Entity                  │
             │                         │
             │ Return to BLoC          │
             │                         │
             └─────────────────────────┘
```

## Application Layers - File Organization

```
lib/
│
├── main.dart                          ◄─── Entry Point
│
├── config/                            ◄─── Configuration Layer
│   ├── routes/                             Navigation
│   │   ├── app_routes.dart                 Route names
│   │   └── route_generator.dart            Route builder
│   └── injection/                          Dependency Injection
│       └── injection_container.dart        DI setup
│
├── core/                              ◄─── Core/Shared Layer
│   ├── constants/                          Constants
│   │   ├── api_constants.dart             API configs
│   │   ├── app_constants.dart             App configs
│   │   └── storage_constants.dart         Storage keys
│   ├── error/                             Error Handling
│   │   ├── exceptions.dart                Data exceptions
│   │   └── failures.dart                  Domain failures
│   ├── network/                           Network
│   │   ├── api_client.dart               HTTP client
│   │   └── network_info.dart             Connectivity
│   ├── theme/                             Theming
│   │   ├── app_theme.dart                Theme config
│   │   └── app_colors.dart               Color palette
│   ├── utils/                             Utilities
│   │   ├── date_formatter.dart           Date utils
│   │   └── validators.dart               Validation
│   └── widgets/                           Shared Widgets
│       ├── custom_button.dart
│       └── loading_widget.dart
│
└── features/                          ◄─── Features Layer
    │
    ├── auth/                          Feature Module
    │   ├── data/                      ├─ Data Layer
    │   ├── domain/                    ├─ Domain Layer
    │   └── presentation/              └─ Presentation Layer
    │
    ├── members/                       Feature Module
    │   ├── data/
    │   ├── domain/
    │   └── presentation/
    │
    └── [other features...]
```

## Complete Member Feature Implementation Map

```
features/members/
│
├── domain/                                    DOMAIN LAYER
│   │
│   ├── entities/
│   │   └── member.dart                       Business Object
│   │       ├── Properties: id, name, email, ...
│   │       ├── Business Logic: isMembershipActive()
│   │       └── No JSON, No Framework
│   │
│   ├── repositories/
│   │   └── member_repository.dart            Contract/Interface
│   │       ├── getMembers() → Either<Failure, List<Member>>
│   │       ├── getMemberById() → Either<Failure, Member>
│   │       ├── addMember() → Either<Failure, Member>
│   │       └── deleteMember() → Either<Failure, void>
│   │
│   └── usecases/
│       ├── get_members_usecase.dart         Business Operation
│       ├── add_member_usecase.dart
│       └── delete_member_usecase.dart
│
├── data/                                     DATA LAYER
│   │
│   ├── models/
│   │   └── member_model.dart                Data Model
│   │       ├── Extends: Member entity
│   │       ├── fromJson() → MemberModel
│   │       ├── toJson() → Map<String, dynamic>
│   │       └── toEntity() → Member
│   │
│   ├── datasources/
│   │   ├── member_remote_datasource.dart   API Communication
│   │   │   ├── getMembers() → List<MemberModel>
│   │   │   ├── addMember() → MemberModel
│   │   │   └── Uses: Dio
│   │   │
│   │   └── member_local_datasource.dart    Local Storage
│   │       ├── cacheMembers() → void
│   │       ├── getCachedMembers() → List<MemberModel>
│   │       └── Uses: Hive/SQLite
│   │
│   └── repositories/
│       └── member_repository_impl.dart      Implementation
│           ├── Implements: MemberRepository
│           ├── Depends: Remote & Local DataSources
│           └── Handles: Network, Caching, Errors
│
└── presentation/                             PRESENTATION LAYER
    │
    ├── bloc/
    │   └── member_bloc.dart                 State Management
    │       ├── Events: LoadMembers, AddMember, ...
    │       ├── States: Loading, Loaded, Error
    │       └── Depends: UseCases
    │
    ├── pages/
    │   ├── members_list_page.dart          List View
    │   ├── member_detail_page.dart         Detail View
    │   └── add_edit_member_page.dart       Form View
    │
    └── widgets/
        ├── member_card.dart                Reusable Card
        └── member_form.dart                Reusable Form
```

## State Management Flow (BLoC)

```
┌──────────────────────────────────────────────────────────────┐
│                    STATE FLOW DIAGRAM                        │
└──────────────────────────────────────────────────────────────┘

                    MemberInitial
                         │
                         │ LoadMembers Event
                         ▼
                   MemberLoading
                         │
                    ┌────┴────┐
                    │         │
             Success│         │Failure
                    │         │
                    ▼         ▼
            MemberLoaded   MemberError
                    │         │
                    │         │ RetryLoad Event
                    │         └──────────┐
                    │                    │
                    │                    ▼
                    │              MemberLoading
                    │                    │
         AddMember  │                    │
            Event   │                    │
                    ▼                    │
            MemberLoading                │
                    │                    │
               ┌────┴────┐               │
               │         │               │
        Success│         │Failure        │
               │         │               │
               ▼         ▼               │
        MemberLoaded  MemberError◄───────┘
```

This visual guide provides a comprehensive understanding of how the architecture works together!

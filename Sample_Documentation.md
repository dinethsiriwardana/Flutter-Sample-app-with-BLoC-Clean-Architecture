# Sample Feature Documentation

## Overview

The Sample feature is a comprehensive implementation of CRUD (Create, Read, Update, Delete) operations following Clean Architecture principles with BLoC pattern for state management. This feature demonstrates best practices for Flutter development including dependency injection, error handling, and reactive programming.

## Architecture Diagram

```mermaid
graph TB
    %% User Interface Layer
    subgraph "🎨 Presentation Layer"
        UI[Sample UI Pages]
        W[Sample Widgets]
        B[Sample BLoC]
        E[Sample Events]
        S[Sample States]
    end

    %% Business Logic Layer
    subgraph "🧠 Domain Layer (Business Logic)"
        EN[Sample Entity]
        R[Sample Repository Interface]
        UC1[Create Use Case]
        UC2[Get List Use Case]
        UC3[Get By ID Use Case]
        UC4[Update Use Case]
        UC5[Delete Use Case]
    end

    %% Data Access Layer
    subgraph "💾 Data Layer"
        RI[Repository Implementation]
        RDS[Remote Data Source]
        LDS[Local Data Source]
        M[Sample Model]
    end

    %% External Services
    subgraph "🔌 External"
        API[REST API Server]
        SP[SharedPreferences]
        DIO[Dio HTTP Client]
        NET[Network Connectivity]
    end

    %% Core Services
    subgraph "⚙️ Core Layer"
        DI[Dependency Injection - GetIt]
        ERR[Error Handling]
        NET_INFO[Network Info]
    end

    %% Flow connections
    UI --> B
    B --> E
    B --> S
    W --> B

    B --> UC1
    B --> UC2
    B --> UC3
    B --> UC4
    B --> UC5

    UC1 --> R
    UC2 --> R
    UC3 --> R
    UC4 --> R
    UC5 --> R

    R --> RI
    RI --> RDS
    RI --> LDS
    RI --> NET_INFO

    RDS --> M
    LDS --> M
    M --> EN

    RDS --> DIO
    LDS --> SP
    DIO --> API
    NET_INFO --> NET

    DI -.-> B
    DI -.-> UC1
    DI -.-> UC2
    DI -.-> UC3
    DI -.-> UC4
    DI -.-> UC5
    DI -.-> RI
    DI -.-> RDS
    DI -.-> LDS

    ERR -.-> RI
    ERR -.-> RDS
    ERR -.-> LDS

    %% Styling
    classDef presentation fill:#e3f2fd,stroke:#1976d2,stroke-width:2px
    classDef domain fill:#f3e5f5,stroke:#7b1fa2,stroke-width:2px
    classDef data fill:#e8f5e8,stroke:#388e3c,stroke-width:2px
    classDef external fill:#fff3e0,stroke:#f57c00,stroke-width:2px
    classDef core fill:#fce4ec,stroke:#c2185b,stroke-width:2px

    class UI,W,B,E,S presentation
    class EN,R,UC1,UC2,UC3,UC4,UC5 domain
    class RI,RDS,LDS,M data
    class API,SP,DIO,NET external
    class DI,ERR,NET_INFO core
```

## Data Flow Sequence

```mermaid
sequenceDiagram
    participant UI as 📱 UI Component
    participant B as 🧠 BLoC
    participant UC as ⚡ Use Case
    participant R as 🏗️ Repository
    participant RDS as 🌐 Remote Data Source
    participant LDS as 💽 Local Data Source
    participant API as 🔗 REST API
    participant Cache as 📦 Cache (SharedPreferences)

    Note over UI,Cache: Create Sample Flow

    UI->>B: SampleCreateRequested(title, description, authToken)
    B->>UC: SampleCreateParams
    UC->>R: createSample(title, description, authToken)
    R->>RDS: createSample(title, description, authToken)
    RDS->>API: POST /api/samples + Bearer Token
    API-->>RDS: Sample JSON Response
    RDS-->>R: SampleModel
    R->>LDS: cacheSample(sampleModel)
    LDS->>Cache: Store JSON string
    Cache-->>LDS: Success
    LDS-->>R: Success
    R-->>UC: SampleEntity
    UC-->>B: Either<Failure, SampleEntity>
    B->>UI: SampleCreateSuccess(sample)

    Note over UI,Cache: Get Samples List Flow

    UI->>B: SampleListRequested(authToken)
    B->>UC: SampleGetListParams
    UC->>R: getSamples(authToken)

    alt Network Available
        R->>RDS: getSamples(authToken)
        RDS->>API: GET /api/samples + Bearer Token
        API-->>RDS: Samples Array JSON
        RDS-->>R: List<SampleModel>
        R->>LDS: cacheSamples(sampleModels)
        LDS->>Cache: Store JSON array
        Cache-->>LDS: Success
        LDS-->>R: Success
    else Network Unavailable
        R->>LDS: getCachedSamples()
        LDS->>Cache: Retrieve JSON array
        Cache-->>LDS: JSON string
        LDS-->>R: List<SampleModel>
    end

    R-->>UC: List<SampleEntity>
    UC-->>B: Either<Failure, List<SampleEntity>>
    B->>UI: SampleListLoaded(samples)
```

## File Structure

```
lib/
├── presentation/sample/              # 🎨 UI Layer
│   ├── bloc/
│   │   ├── sample_bloc.dart         # State management coordinator
│   │   ├── sample_event.dart        # User actions and triggers
│   │   └── sample_state.dart        # UI states
│   ├── pages/
│   │   ├── sample_list_page.dart    # Main samples list page
│   │   └── sample_create_page.dart  # Create new sample page
│   └── widgets/
│       ├── sample_list_view.dart    # List view with state handling
│       ├── sample_list_item.dart    # Individual list item
│       └── sample_form.dart         # Reusable form component
├── domain/sample/                    # 🧠 Business Logic Layer
│   ├── entities/
│   │   └── sample_entity.dart       # Core business object
│   ├── repositories/
│   │   └── sample_repository.dart   # Data access contract
│   └── usecases/
│       ├── sample_create_usecase.dart
│       ├── sample_get_list_usecase.dart
│       ├── sample_get_by_id_usecase.dart
│       ├── sample_update_usecase.dart
│       └── sample_delete_usecase.dart
├── data/sample/                      # 💾 Data Access Layer
│   ├── models/
│   │   └── sample_model.dart        # JSON serialization model
│   ├── datasources/
│   │   ├── sample_remote_data_source.dart  # API communication
│   │   └── sample_local_data_source.dart   # Local storage
│   └── repositories/
│       └── sample_repository_impl.dart     # Repository implementation
└── injection.dart                    # ⚙️ Dependency injection setup
```

## Detailed Component Explanation

### 1. 🎨 Presentation Layer

#### SampleBloc (`sample_bloc.dart`)

**Purpose**: Central coordinator for all sample-related state management
**Dependencies**: All 5 use cases injected via constructor
**Key Methods**:

- `_onCreateRequested()` - Handles sample creation
- `_onListRequested()` - Handles list fetching
- `_onDetailRequested()` - Handles single sample retrieval
- `_onUpdateRequested()` - Handles sample updates
- `_onDeleteRequested()` - Handles sample deletion

```dart
// Dependency injection in constructor
SampleBloc({
  required this.createUseCase,     // From GetIt: sl<SampleCreateUseCase>()
  required this.getListUseCase,    // From GetIt: sl<SampleGetListUseCase>()
  required this.getByIdUseCase,    // From GetIt: sl<SampleGetByIdUseCase>()
  required this.updateUseCase,     // From GetIt: sl<SampleUpdateUseCase>()
  required this.deleteUseCase,     // From GetIt: sl<SampleDeleteUseCase>()
})
```

**Why these dependencies**: Each use case encapsulates specific business logic, following Single Responsibility Principle.

#### SampleEvents (`sample_event.dart`)

**Purpose**: Immutable data classes representing user actions
**Key Events**:

- `SampleCreateRequested` - User submits create form
- `SampleListRequested` - User opens samples list
- `SampleDetailRequested` - User taps on specific sample
- `SampleUpdateRequested` - User submits edit form
- `SampleDeleteRequested` - User confirms deletion

**Why authToken in every event**: Every API call requires authentication. Token is passed from UI layer after being retrieved from local storage.

#### SampleStates (`sample_state.dart`)

**Purpose**: Immutable data classes representing UI states
**Key States**:

- `SampleLoading` - During async operations
- `SampleListLoaded` - When samples list is available
- `SampleCreateSuccess` - After successful creation
- `SampleError` - When operations fail

### 2. 🧠 Domain Layer (Business Logic)

#### SampleEntity (`sample_entity.dart`)

**Purpose**: Core business object representing a sample
**Key Properties**:

- `id`: Unique identifier (UUID from server)
- `title`: User-provided sample name
- `description`: Detailed sample information
- `userId`: Owner identification for security
- `createdAt`/`updatedAt`: Audit timestamps
- `status`: Sample state (active/inactive/pending)

**Why Equatable**: BLoC pattern requires value equality to determine state changes. Without Equatable, identical objects would be considered different, causing unnecessary UI rebuilds.

#### SampleRepository (`sample_repository.dart`)

**Purpose**: Abstract contract for data access operations
**Why abstract**: Enables Dependency Inversion Principle. Use cases depend on abstraction, not concrete implementation.

**Authentication pattern**: Every method requires `authToken` parameter because:

- API requires Bearer token authentication
- Server validates user ownership
- Prevents unauthorized access to other users' data

#### Use Cases (`sample_*_usecase.dart`)

**Purpose**: Encapsulate specific business operations
**Pattern**: Each use case implements `UseCase<ReturnType, ParamsType>`
**Why separate use cases**: Single Responsibility Principle - each handles one business operation

**Example - SampleCreateUseCase**:

```dart
class SampleCreateUseCase implements UseCase<SampleEntity, SampleCreateParams> {
  final SampleRepository repository;  // Injected via constructor from GetIt

  // Constructor dependency injection
  SampleCreateUseCase(this.repository);

  @override
  Future<Either<Failure, SampleEntity>> call(SampleCreateParams params) async {
    return await repository.createSample(
      title: params.title,
      description: params.description,
      authToken: params.authToken,
    );
  }
}
```

**Dependency injection**: Repository is injected via constructor, provided by GetIt service locator configured in `injection.dart`.

### 3. 💾 Data Layer

#### SampleModel (`sample_model.dart`)

**Purpose**: Data Transfer Object for API communication
**Key Methods**:

- `fromJson()` - Converts API response to Dart object
- `toJson()` - Converts Dart object to API request
- `toEntity()` - Converts to domain entity
- `fromEntity()` - Converts from domain entity

**Why separate from Entity**: Clean Architecture separation. Entity represents business concepts, Model handles data transformation.

**Date handling**: API returns ISO 8601 strings, converted to DateTime objects in entity.

#### SampleRemoteDataSource (`sample_remote_data_source.dart`)

**Purpose**: Handles HTTP API communication
**Dependencies**:

- `DioClient` - Injected via constructor from GetIt
- Provides configured HTTP client with base URL, interceptors, etc.

**Authentication pattern**: Every API call includes:

```dart
options: Options(
  headers: {
    'Authorization': 'Bearer $authToken',
    'Content-Type': 'application/json',
  },
),
```

**Error handling**: Converts HTTP errors to domain exceptions:

- 401 → `AuthException` (invalid token)
- 400 → `ValidationException` (bad request)
- 404 → `ServerException` (not found)
- 500 → `ServerException` (server error)

#### SampleLocalDataSource (`sample_local_data_source.dart`)

**Purpose**: Manages local caching with SharedPreferences
**Dependencies**:

- `SharedPreferences` - Injected via constructor from GetIt

**Caching strategy**:

- Stores JSON strings in SharedPreferences
- Cache expiry: 1 hour for data freshness
- Individual sample caching for quick access
- Cache invalidation on successful operations

**Why caching**:

- Offline access to previously loaded data
- Improved performance by reducing API calls
- Better user experience with instant data loading

#### SampleRepositoryImpl (`sample_repository_impl.dart`)

**Purpose**: Coordinates between remote and local data sources
**Dependencies**:

- `SampleRemoteDataSource` - For API operations
- `SampleLocalDataSource` - For caching
- `NetworkInfo` - For connectivity checking

**Data strategy**:

1. **Create/Update/Delete**: Always require network, cache on success
2. **Read operations**: Network first, cache fallback

**Error handling flow**:

```dart
try {
  // Try remote API
  final result = await remoteDataSource.operation();
  await localDataSource.cache(result);
  return Right(result.toEntity());
} on AuthException catch (e) {
  return Left(AuthFailure(e.message));
} on ServerException catch (e) {
  // Try cache as fallback for read operations
  return _getCachedDataAsFallback(e.message);
}
```

### 4. ⚙️ Dependency Injection Setup

#### injection.dart Configuration

**Purpose**: Configures GetIt service locator with all dependencies

**Registration pattern**:

```dart
// Features - Sample (in dependency order)
sl.registerFactory(() => SampleBloc(/*all use cases*/));           // Factory: new instance each time
sl.registerLazySingleton(() => SampleCreateUseCase(sl()));         // Lazy Singleton: created when first requested
sl.registerLazySingleton<SampleRepository>(() => SampleRepositoryImpl(/*deps*/)); // Interface binding
sl.registerLazySingleton<SampleRemoteDataSource>(() => SampleRemoteDataSourceImpl(/*deps*/));
sl.registerLazySingleton<SampleLocalDataSource>(() => SampleLocalDataSourceImpl(/*deps*/));
```

**Why this pattern**:

- **Factory for BLoCs**: Each page gets fresh instance, prevents state leakage
- **Lazy Singleton for Use Cases**: Business logic objects can be reused
- **Lazy Singleton for Repositories**: Data access coordination can be shared
- **Interface binding**: Enables easy testing and implementation swapping

## Authentication Flow

### Token Management

1. **Login**: User credentials → API → JWT token → Local storage (SharedPreferences)
2. **Storage**: AuthLocalDataSource stores token using key 'AUTH_TOKEN'
3. **Retrieval**: Sample pages get token via `authLocalDataSource.getAuthToken()`
4. **Usage**: Token included in all API requests as Bearer token
5. **Validation**: Server validates token and returns user-specific data

### Security Considerations

- Token stored securely in SharedPreferences
- All API endpoints require authentication
- Server validates token and user ownership
- Client-side token validation for early error detection
- Automatic logout on authentication failures

## Error Handling Strategy

### Exception → Failure Conversion

```dart
// Data Layer Exceptions (technical)
AuthException → AuthFailure           // Invalid credentials/token
ServerException → ServerFailure       // Network/server issues
ValidationException → ValidationFailure // Invalid input data
CacheException → CacheFailure         // Local storage issues

// Domain Layer Failures (business)
ConnectionFailure                     // No internet connection
```

### User Experience

- **Loading states**: Show progress indicators during operations
- **Error states**: Display user-friendly error messages with retry options
- **Success feedback**: Show confirmation messages for completed operations
- **Graceful degradation**: Show cached data when network fails

## State Management Flow

### BLoC Pattern Implementation

1. **UI Event**: User interaction triggers event dispatch
2. **Event Handling**: BLoC receives event and calls appropriate use case
3. **Business Logic**: Use case executes business rules via repository
4. **Data Access**: Repository coordinates between remote and local sources
5. **State Emission**: BLoC emits new state based on operation result
6. **UI Update**: BlocBuilder/BlocListener rebuilds UI components

### State Transitions

```
SampleInitial → SampleLoading → SampleListLoaded
SampleInitial → SampleLoading → SampleCreateSuccess
SampleInitial → SampleLoading → SampleError
```

## Performance Optimizations

### Caching Strategy

- **List caching**: Store entire samples list for offline access
- **Individual caching**: Quick access to recently viewed samples
- **Cache expiry**: 1-hour validity to balance freshness and performance
- **Smart invalidation**: Update cache on successful mutations

### Network Optimization

- **Request deduplication**: Prevent multiple simultaneous requests
- **Optimistic updates**: Update UI immediately, rollback on failure
- **Pagination**: Load samples in chunks (future enhancement)
- **Background sync**: Sync changes when network becomes available

## Testing Strategy

### Unit Tests

- **Use Cases**: Test business logic with mock repositories
- **Repositories**: Test data coordination with mock data sources
- **BLoCs**: Test state transitions with mock use cases
- **Models**: Test JSON serialization/deserialization

### Integration Tests

- **Data Sources**: Test API communication and caching
- **Repository Implementation**: Test coordination between sources
- **BLoC Integration**: Test complete user flows

### Widget Tests

- **Form Validation**: Test input validation and error display
- **List Rendering**: Test sample list display and interactions
- **Navigation**: Test page transitions and data passing

## Future Enhancements

### Features

- **Search & Filter**: Find samples by title, status, date
- **Pagination**: Load samples in chunks for better performance
- **Offline Sync**: Queue operations when offline, sync when online
- **Image Upload**: Add image attachments to samples
- **Categories**: Organize samples into categories
- **Sharing**: Share samples with other users
- **Export**: Export samples to various formats

### Technical Improvements

- **Real-time Updates**: WebSocket integration for live updates
- **Advanced Caching**: Implement proper cache management library
- **Background Processing**: Handle operations in background
- **Push Notifications**: Notify users of important updates
- **Analytics**: Track user behavior and feature usage
- **A/B Testing**: Experiment with different UI approaches

## Conclusion

The Sample feature demonstrates a complete implementation of Clean Architecture principles in Flutter, providing a solid foundation for scalable mobile applications. The separation of concerns, dependency injection, and reactive state management create a maintainable and testable codebase that can evolve with changing requirements.

Key architectural benefits:

- **Maintainability**: Clear separation makes changes predictable and safe
- **Testability**: Isolated components can be tested independently
- **Scalability**: New features can be added following the same patterns
- **Flexibility**: Components can be replaced without affecting others
- **Reusability**: Patterns can be applied to other features consistently

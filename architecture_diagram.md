# Sample Mobile App Architecture Diagram

## Overview

This Flutter application follows **Clean Architecture** principles with **BLoC** pattern for state management. The app is structured into four main layers: Presentation, Domain, Data, and Core.

## Architecture Flow

```mermaid
graph TB
    %% Entry Point
    A[main.dart] --> B[Initialize DI]
    B --> C[App.dart - MaterialApp]

    %% Dependency Injection
    DI[Dependency Injection<br/>GetIt Service Locator]
    DI --> BlocP[Presentation Layer Blocs]
    DI --> UC[Domain Layer Use Cases]
    DI --> Repo[Domain Layer Repositories]
    DI --> DS[Data Layer Data Sources]
    DI --> Core[Core Layer Services]

    %% Clean Architecture Layers
    subgraph "Presentation Layer (UI)"
        P1[LoginPage]
        P2[HomePage]
        P3[LoginForm Widget]
        P4[HomeView Widget]
        P5[LoginBloc]
        P6[HomeBloc]
    end

    subgraph "Domain Layer (Business Logic)"
        D1[AuthRepository Interface]
        D2[LoginUseCase]
        D3[Auth Entities]
    end

    subgraph "Data Layer (Data Access)"
        DA1[AuthRepositoryImpl]
        DA2[AuthRemoteDataSource]
        DA3[AuthLocalDataSource]
        DA4[Auth Models]
    end

    subgraph "Core Layer (Utilities)"
        C1[NetworkInfo]
        C2[Error Handling]
        C3[Base Use Case]
    end

    subgraph "External Dependencies"
        E1[HTTP Client]
        E2[SharedPreferences]
        E3[Connectivity]
        E4[Internet Connection]
    end

    %% Flow Connections
    C --> P1
    C --> P2
    P1 --> P3
    P2 --> P4
    P3 --> P5
    P4 --> P6

    P5 --> D2
    P6 --> D2

    D2 --> D1
    D1 --> DA1

    DA1 --> DA2
    DA1 --> DA3
    DA1 --> C1

    DA2 --> E1
    DA3 --> E2
    C1 --> E3

    %% Data Flow
    DF1[User Input] --> P3
    P3 --> P5
    P5 --> D2
    D2 --> DA1
    DA1 --> DA2
    DA2 --> API[REST API]
    API --> DA2
    DA2 --> DA1
    DA1 --> D2
    D2 --> P5
    P5 --> P3
    P3 --> UI[UI Update]

    %% Navigation Flow
    NF1[App Start] --> A
    A --> C
    C --> P1
    P1 --> Auth[Authentication Check]
    Auth -->|Success| P2
    Auth -->|Failure| P1

    %% Styling
    classDef presentation fill:#e1f5fe,stroke:#01579b,stroke-width:2px
    classDef domain fill:#f3e5f5,stroke:#4a148c,stroke-width:2px
    classDef data fill:#e8f5e8,stroke:#1b5e20,stroke-width:2px
    classDef core fill:#fff3e0,stroke:#e65100,stroke-width:2px
    classDef external fill:#fce4ec,stroke:#880e4f,stroke-width:2px

    class P1,P2,P3,P4,P5,P6 presentation
    class D1,D2,D3 domain
    class DA1,DA2,DA3,DA4 data
    class C1,C2,C3 core
    class E1,E2,E3,E4 external
```

## Detailed Component Descriptions

### 1. Presentation Layer

- **Pages**: `LoginPage`, `HomePage` - Main screens
- **Widgets**: `LoginForm`, `HomeView` - UI components
- **Blocs**: `LoginBloc`, `HomeBloc` - State management using BLoC pattern
- **Theme**: Custom theme with responsive breakpoints

### 2. Domain Layer

- **Entities**: Business objects (User, Auth data)
- **Use Cases**: Business logic operations (`LoginUseCase`)
- **Repository Interfaces**: Abstract data access contracts

### 3. Data Layer

- **Repository Implementations**: Concrete data access logic
- **Data Sources**:
  - `AuthRemoteDataSource`: API communication
  - `AuthLocalDataSource`: Local storage (SharedPreferences)
- **Models**: Data transfer objects

### 4. Core Layer

- **NetworkInfo**: Connectivity checking
- **Error Handling**: Centralized error management
- **Base Classes**: Reusable utilities

## Data Flow Sequence

1. **User Interaction** → Widget receives input
2. **Event Dispatch** → Widget sends event to BLoC
3. **Business Logic** → BLoC calls Use Case
4. **Data Access** → Use Case calls Repository
5. **Data Retrieval** → Repository coordinates Data Sources
6. **Network Check** → Repository checks connectivity
7. **API Call/Local Storage** → Data Source performs operation
8. **Data Processing** → Repository processes response
9. **State Update** → BLoC receives result and updates state
10. **UI Update** → Widget rebuilds based on new state

## Key Technologies Used

- **Flutter**: UI Framework
- **BLoC**: State Management
- **GetIt**: Dependency Injection
- **Dartz**: Functional Programming (Either for error handling)
- **HTTP**: Network requests
- **SharedPreferences**: Local storage
- **Connectivity Plus**: Network connectivity detection
- **Responsive Framework**: Responsive UI breakpoints

## Dependency Injection Flow

```mermaid
graph LR
    A[main.dart] --> B[di.init()]
    B --> C[Register External Dependencies]
    C --> D[Register Core Services]
    D --> E[Register Data Sources]
    E --> F[Register Repositories]
    F --> G[Register Use Cases]
    G --> H[Register Blocs]

    C --> I[HTTP Client]
    C --> J[SharedPreferences]
    C --> K[Connectivity]

    D --> L[NetworkInfo]

    E --> M[AuthRemoteDataSource]
    E --> N[AuthLocalDataSource]

    F --> O[AuthRepository]

    G --> P[LoginUseCase]

    H --> Q[LoginBloc]
    H --> R[HomeBloc]
```

## Navigation Flow

```mermaid
stateDiagram-v2
    [*] --> AppInitialization
    AppInitialization --> LoginPage: Initial Route
    LoginPage --> AuthenticationCheck
    AuthenticationCheck --> HomePage: Success
    AuthenticationCheck --> LoginPage: Failure/Logout
    HomePage --> LoginPage: Logout
    HomePage --> [*]: App Close
```

This architecture ensures:

- **Separation of Concerns**: Each layer has a specific responsibility
- **Testability**: Business logic is isolated from UI and data layers
- **Maintainability**: Changes in one layer don't affect others
- **Scalability**: Easy to add new features following the same pattern
- **Dependency Inversion**: High-level modules don't depend on low-level modules

# Firebase Authentication Implementation

This document provides a comprehensive guide to the Firebase Authentication implementation in this Flutter app using Clean Architecture principles.

## 🚀 Features

- ✅ Email/Password Sign In
- ✅ Email/Password Sign Up
- ✅ Sign Out
- ✅ Password Reset
- ✅ Email Verification
- ✅ Auth State Management with BLoC
- ✅ Real-time Auth State Changes
- ✅ Clean Architecture Implementation
- ✅ Dependency Injection with GetIt

## 📁 Project Structure

```
lib/
├── domain/auth/
│   ├── entities/
│   │   └── user.dart                    # User entity
│   ├── repositories/
│   │   └── auth_repository.dart         # Auth repository interface
│   └── usecases/
│       ├── sign_in_with_email_and_password_usecase.dart
│       ├── sign_up_with_email_and_password_usecase.dart
│       ├── sign_out_usecase.dart
│       ├── get_current_user_usecase.dart
│       └── send_password_reset_email_usecase.dart
├── data/auth/
│   ├── models/
│   │   └── user_model.dart              # User model with Firebase User mapping
│   ├── datasources/
│   │   ├── auth_remote_data_source.dart # Firebase Auth data source
│   │   └── auth_local_data_source.dart  # Local storage data source
│   └── repositories/
│       └── auth_repository_impl.dart    # Repository implementation
├── presentation/
│   ├── bloc/auth/
│   │   ├── auth_bloc.dart              # Main Auth BLoC
│   │   ├── auth_event.dart             # Auth events
│   │   └── auth_state.dart             # Auth states
│   ├── pages/auth/
│   │   └── auth_page.dart              # Authentication UI
│   └── widgets/
│       └── auth_wrapper.dart           # Auth wrapper widget
└── injection.dart                       # Dependency injection setup
```

## 🔧 Setup Instructions

### 1. Dependencies

The following dependencies are already added to `pubspec.yaml`:

```yaml
dependencies:
  firebase_core: ^3.6.0
  firebase_auth: ^5.3.1
  flutter_bloc: ^8.1.2
  get_it: ^7.2.0
  dartz: ^0.10.1
  equatable: ^2.0.5
```

### 2. Firebase Configuration

Firebase is already configured in `main.dart`:

```dart
await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
```

### 3. Dependency Injection

All dependencies are registered in `injection.dart`. The setup includes:

- Firebase Auth instance
- Repository implementations
- Use cases
- BLoC instances

## 💻 Usage Examples

### Basic Authentication Flow

```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'presentation/auth/bloc/auth_bloc/auth_bloc.dart';
import 'presentation/widgets/auth_wrapper.dart';
import 'injection.dart' as di;

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AuthWrapper(
        child: HomePage(), // Your main app content
      ),
    );
  }
}
```

### Manual Authentication

```dart
// Sign In
context.read<AuthBloc>().add(
  AuthSignInRequested(
    email: 'user@example.com',
    password: 'password123',
  ),
);

// Sign Up
context.read<AuthBloc>().add(
  AuthSignUpRequested(
    email: 'user@example.com',
    password: 'password123',
  ),
);

// Sign Out
context.read<AuthBloc>().add(AuthSignOutRequested());

// Password Reset
context.read<AuthBloc>().add(
  AuthPasswordResetRequested(email: 'user@example.com'),
);

// Email Verification
context.read<AuthBloc>().add(AuthEmailVerificationRequested());
```

### Listening to Auth State

```dart
BlocListener<AuthBloc, AuthState>(
  listener: (context, state) {
    if (state is AuthAuthenticated) {
      // User is signed in
      print('User: ${state.user.email}');
    } else if (state is AuthUnauthenticated) {
      // User is signed out
      print('User signed out');
    } else if (state is AuthError) {
      // Handle error
      print('Auth error: ${state.message}');
    }
  },
  child: YourWidget(),
)
```

### Protecting Routes

```dart
class ProtectedWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthAuthenticated) {
          return YourProtectedContent();
        } else {
          return LoginScreen();
        }
      },
    );
  }
}
```

## 🎯 Auth States

- `AuthInitial` - Initial state
- `AuthLoading` - Loading state during auth operations
- `AuthAuthenticated` - User is signed in
- `AuthUnauthenticated` - User is signed out
- `AuthError` - Error occurred during auth operation
- `AuthPasswordResetSent` - Password reset email sent
- `AuthEmailVerificationSent` - Email verification sent

## 🔥 Firebase Auth Events

- `AuthStarted` - Initialize auth state
- `AuthSignInRequested` - Sign in with email/password
- `AuthSignUpRequested` - Sign up with email/password
- `AuthSignOutRequested` - Sign out current user
- `AuthPasswordResetRequested` - Send password reset email
- `AuthEmailVerificationRequested` - Send email verification
- `AuthUserChanged` - User state changed (internal event)

## 🧪 Testing the Implementation

1. **Run the app:**

   ```bash
   flutter run
   ```

2. **Test Authentication Flow:**

   - Navigate to the auth page
   - Try signing up with a new email
   - Check email verification
   - Test password reset
   - Test sign in/out

3. **Use the demo page:**
   ```dart
   // In your app, navigate to AuthPage to test all features
   Navigator.push(
     context,
     MaterialPageRoute(builder: (context) => AuthPage()),
   );
   ```

## 🛡️ Security Best Practices

1. **Password Validation:**

   - Minimum 6 characters (enforced by Firebase)
   - Additional validation can be added in the UI

2. **Email Verification:**

   - Always check `user.emailVerified` for sensitive operations
   - Prompt users to verify their email

3. **Error Handling:**

   - All Firebase exceptions are caught and converted to user-friendly messages
   - Network connectivity is checked before operations

4. **State Management:**
   - Auth state is centrally managed with BLoC
   - Real-time updates through Firebase Auth state changes

## 🔍 Debugging

### Common Issues:

1. **Firebase not initialized:**

   - Ensure `Firebase.initializeApp()` is called in `main()`

2. **Missing dependencies:**

   - Run `flutter pub get` after adding Firebase Auth

3. **Auth state not updating:**
   - Check if `AuthStarted` event is dispatched
   - Verify BLoC provider is properly set up

### Debug Auth State:

```dart
BlocConsumer<AuthBloc, AuthState>(
  listener: (context, state) {
    print('Auth State Changed: ${state.runtimeType}');
  },
  builder: (context, state) => YourWidget(),
)
```

## 📱 UI Components

### AuthPage Features:

- Email/password input with validation
- Toggle between sign in/sign up modes
- Forgot password functionality
- Email verification button
- Current user information display
- Loading states and error handling

### AuthWrapper Features:

- Automatic authentication checking
- Route protection
- Loading screen during auth initialization
- Seamless navigation between auth and main app

## 🚀 Next Steps

1. **Add Social Authentication:**

   - Google Sign In
   - Apple Sign In
   - Facebook Login

2. **Enhanced Security:**

   - Multi-factor authentication
   - Biometric authentication
   - Session management

3. **User Profile Management:**

   - Update profile information
   - Change password
   - Delete account

4. **Advanced Features:**
   - Anonymous authentication
   - Phone number authentication
   - Custom authentication providers

## 📚 Documentation References

- [Firebase Auth Documentation](https://firebase.google.com/docs/auth)
- [FlutterFire Auth Plugin](https://firebase.flutter.dev/docs/auth/overview)
- [BLoC State Management](https://bloclibrary.dev)
- [Clean Architecture in Flutter](https://github.com/ResoCoder/flutter-tdd-clean-architecture-course)

---

This Firebase Authentication implementation provides a solid foundation for secure user authentication in your Flutter app. The clean architecture ensures maintainability and testability, while the BLoC pattern provides predictable state management.

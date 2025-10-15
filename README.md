# Sample Mobile

A comprehensive mobile application designed for medical support with AI-powered features to enhance healthcare delivery and patient management.

## 📋 Overview

Sample (Quick Response Assistant) is a Flutter-based mobile application that provides healthcare professionals and patients with AI-enhanced tools for medical support.

## ✨ Key Features

### 🔐 Authentication System

- Secure user authentication with email and password
- Persistent login sessions
- Automatic logout functionality
- User profile management

## 🏗️ Architecture

The application follows **Clean Architecture** principles with the following layers:

### Presentation Layer

- **BLoC Pattern**: State management using flutter_bloc
- **Responsive UI**: Adaptive layouts for different screen sizes
- **Custom Widgets**: Reusable UI components

### Domain Layer

- **Use Cases**: Business logic encapsulation
- **Entities**: Core business objects (User, Medical Records)
- **Repositories**: Abstract data access interfaces

### Data Layer

- **Remote Data Sources**: API communication
- **Local Data Sources**: Local storage management
- **Repository Implementations**: Data access logic

### Core Layer

- **Network Info**: Connectivity monitoring
- **Error Handling**: Centralized error management
- **Dependency Injection**: Service locator pattern

## 🛠️ Technology Stack

### Frontend

- **Flutter**: Cross-platform mobile development
- **Dart**: Programming language
- **Material Design**: UI component library

### State Management

- **flutter_bloc**: BLoC pattern implementation
- **get_it**: Dependency injection
- **equatable**: Value equality

### Networking & Storage

- **http**: HTTP client for API calls
- **shared_preferences**: Local data persistence
- **connectivity_plus**: Network connectivity detection

### UI/UX

- **responsive_framework**: Responsive design
- **Custom Fonts**: Inter and JetBrains Mono
- **Material Icons**: Icon library

## 📱 Supported Platforms

- **iOS**: 12.0+
- **Android**: API 21+
- **Web**: Modern browsers
- **Desktop**: Windows, macOS, Linux

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK (3.8.1 or higher)
- Android Studio / Xcode for mobile development
- Git for version control

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/Majstro-io/Sample-mobile.git
   cd Sample-mobile
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Configure environment variables**

   Copy the example environment file and update it with your configuration:

   ```bash
   cp .env.example .env
   ```

   Edit the `.env` file with your API settings:

   ```env
   # API Configuration
   BASE_URL=https://your-api-url.com
   API_VERSION=v1

   # Network Configuration
   CONNECT_TIMEOUT=30
   RECEIVE_TIMEOUT=30

   # Debug Configuration
   DEBUG_MODE=true
   ```

   **Environment-specific configurations:**

   For different environments, you can use the provided template files:

   ```bash
   # Development
   cp .env.development .env

   # Staging
   cp .env.staging .env

   # Production
   cp .env.production .env
   ```

   # Debug Configuration

   DEBUG_MODE=true

   ```

   ```

4. **Run the application**
   ```bash
   flutter run
   ```

### Development Setup

1. **Code formatting**

   ```bash
   flutter format lib/
   ```

2. **Static analysis**

   ```bash
   flutter analyze
   ```

3. **Run tests**
   ```bash
   flutter test
   ```

## 📂 Project Structure

```
lib/
├── app.dart                 # Main application widget
├── main.dart               # Application entry point
├── injection.dart          # Dependency injection setup
├── core/                   # Core business logic
│   ├── error/             # Error handling
│   ├── network_info.dart  # Network connectivity
│   └── usecase/           # Base use case classes
├── data/                   # Data layer
│   └── auth/              # Authentication data sources
├── domain/                 # Domain layer
│   └── auth/              # Authentication business logic
├── presentation/           # Presentation layer
│   ├── auth/              # Authentication UI
│   ├── home/              # Home dashboard UI
│   └── shared/            # Shared UI components
└── shared/                 # Shared utilities
    ├── theme/             # App theming
    └── widgets/           # Reusable widgets
```

## 🎨 Design System

### Color Palette

- **Primary Blue**: #006AD7 (Main brand color)
- **Light Blue**: #9AD9EA (Secondary accent)
- **Dark Blue**: #21277B (Dark theme elements)
- **Success**: #388E3C (Positive actions)
- **Error**: #D32F2F (Error states)
- **Warning**: #F57C00 (Warning messages)

### Typography

- **Primary Font**: Inter (UI text)
- **Secondary Font**: Inter (Headings)
- **Monospace Font**: JetBrains Mono (Code/data)

### Responsive Breakpoints

- **Mobile**: 0-450px
- **Tablet**: 451-800px
- **Desktop**: 801-1920px
- **4K**: 1921px+

## 🔧 Configuration

### Environment Variables

Create a `.env` file in the root directory:

```env
API_BASE_URL=https://api.Sample-medical.com
ENABLE_DEBUG_MODE=false
DEFAULT_TIMEOUT=30000
```

### Build Configuration

**Android**:

```bash
flutter build apk --release
```

**iOS**:

```bash
flutter build ios --release
```

**Web**:

```bash
flutter build web --release
```

## 🧪 Testing

### Unit Tests

```bash
flutter test --coverage
```

### Integration Tests

```bash
flutter test integration_test/
```

### Widget Tests

```bash
flutter test test/widget_test.dart
```

## 📦 Deployment

### Android

1. Generate signed APK/AAB
2. Upload to Google Play Console
3. Configure app details and screenshots
4. Publish to production

### iOS

1. Generate signed IPA
2. Upload to App Store Connect
3. Configure app metadata
4. Submit for review

### Web

1. Build web assets
2. Deploy to web server or CDN
3. Configure domain and SSL

## 🔒 Security Features

- **Data Encryption**: Sensitive data encrypted at rest
- **Secure Authentication**: JWT-based auth system
- **Network Security**: HTTPS-only communications
- **Input Validation**: Comprehensive input sanitization
- **Session Management**: Secure session handling

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Style Guidelines

- Follow Dart style guide
- Use meaningful variable names
- Add documentation comments
- Write comprehensive tests
- Follow Clean Architecture principles

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

**Sample Mobile** - Revolutionizing healthcare with AI-powered mobile solutions.

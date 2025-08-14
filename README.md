# Flutter Authentication Frontend

A modern, cross-platform Flutter application with JWT authentication, responsive design, and persistent user sessions. Connects seamlessly to Flask Python backend.

## 🚀 Features

- ✅ **JWT Authentication** - Secure token-based authentication with automatic persistence
- ✅ **Cross-Platform** - Android, iOS, Web, Windows, macOS, Linux support
- ✅ **Responsive Design** - Adaptive layouts for mobile, tablet, and desktop
- ✅ **Persistent Sessions** - User data survives app restarts and page refreshes
- ✅ **Material Design 3** - Modern UI with dynamic theming
- ✅ **Real-time Notifications** - Toast notifications with auto-hide functionality
- ✅ **Form Validation** - Comprehensive email and password validation
- ✅ **3 Core Pages**:
  - **Login Page** - Secure user authentication
  - **Register Page** - New user registration
  - **Home Page** - User profile and dashboard

## 📱 Platform Support

| Platform | Status | Command |
|----------|--------|---------|
| **Web** | ✅ Ready | `flutter run -d chrome` |
| **Android** | ✅ Ready | `flutter run -d android` |
| **iOS** | ✅ Ready | `flutter run -d ios` |
| **Windows** | ✅ Ready | `flutter run -d windows` |
| **macOS** | ✅ Ready | `flutter run -d macos` |
| **Linux** | ✅ Ready | `flutter run -d linux` |

## 🛠️ Quick Setup (Step-by-Step)

### Step 1: Prerequisites
```bash
# Check Flutter version (requires 3.8.1+)
flutter --version

# Check available devices
flutter devices

# Check Flutter setup
flutter doctor
```

### Step 2: Install Dependencies
```bash
# Navigate to frontend directory
cd fronted

# Clean any previous builds
flutter clean

# Get all dependencies
flutter pub get

# Verify dependencies
flutter pub deps
```

### Step 3: Configure Backend Connection

Edit `lib/services/auth_service.dart` and set the correct backend URL:

```dart
// For Web Development (Chrome)
static const String baseUrl = 'http://127.0.0.1:5000';

// For Android Emulator
static const String baseUrl = 'http://10.0.2.2:5000';

// For iOS Simulator
static const String baseUrl = 'http://localhost:5000';

// For Physical Device (replace with your computer's IP)
static const String baseUrl = 'http://192.168.1.100:5000';
```

### Step 4: Start Backend Server
```bash
# In a separate terminal, navigate to backend
cd ../flask-auth-app

# Install backend dependencies (if not done)
pip3 install --break-system-packages -r requirements.txt

# Start Flask server
python3 src/app.py

# Verify backend is running at http://127.0.0.1:5000
```

### Step 5: Run Flutter App

#### Web Development (Recommended)
```bash
cd fronted
flutter run -d chrome
```

#### Android Development
```bash
# Start Android emulator first
flutter emulators --launch <emulator_id>

# Run on Android
flutter run -d android
```

#### iOS Development (macOS only)
```bash
# Open iOS simulator
open -a Simulator

# Run on iOS
flutter run -d ios
```

#### Desktop Development
```bash
# Windows
flutter run -d windows

# macOS
flutter run -d macos

# Linux (requires additional setup)
flutter run -d linux
```

## 🏗️ Project Architecture

```
lib/
├── main.dart                     # App entry point and routing
├── models/
│   └── user_model.dart          # User data model with JSON serialization
├── pages/
│   ├── login_page.dart          # Login screen with validation
│   ├── register_page.dart       # Registration with password confirmation
│   └── home_page.dart           # Dashboard with user profile
├── services/
│   ├── auth_service.dart        # API service for backend communication
│   └── storage_service.dart     # Local storage for JWT persistence
└── widgets/
    ├── modern_notification.dart  # Toast notification system
    └── responsive_container.dart # Responsive layout wrapper
```

## 🔐 Authentication Flow

### Login Process
1. **User Input** → Email and password validation
2. **API Call** → `POST /auth/login` to Flask backend
3. **JWT Token** → Receive and store token locally
4. **Navigation** → Redirect to home page
5. **Persistence** → Token saved for future sessions

### Register Process
1. **User Input** → Email, password, and confirmation
2. **Validation** → Client-side form validation
3. **API Call** → `POST /auth/register` to Flask backend
4. **Success** → Redirect to login page

### Session Management
- **Auto-login** → Check stored token on app start
- **Token Refresh** → Handle expired tokens gracefully
- **Logout** → Clear stored data and redirect to login

## 📱 Responsive Breakpoints

### Mobile (< 600px)
- **Single column layout**
- **Bottom navigation**
- **Touch-optimized buttons**
- **Vertical form layout**

### Tablet (600px - 1200px)
- **Card-based layout**
- **Centered content**
- **Larger touch targets**
- **Better spacing**

### Desktop (> 1200px)
- **Sidebar navigation**
- **Multi-column layout**
- **Hover states**
- **Keyboard shortcuts**

## 🎨 UI Components

### Modern Notification System
```dart
// Success notification
ModernNotification.showSuccess(context, 'Login successful!');

// Error notification
ModernNotification.showError(context, 'Invalid credentials');

// Loading dialog
ModernNotification.showLoading(context, 'Logging in...');
```

### Responsive Container
```dart
ResponsiveContainer(
  child: YourWidget(),
  maxWidth: 600,
  padding: EdgeInsets.all(16),
)
```

## 🌐 API Integration

### Endpoints Used
```dart
// Authentication
POST /auth/login       # User login with JWT
POST /auth/register    # User registration
GET  /auth/profile     # Get user profile (protected)

// Public API
GET  /api/users        # Get all users (public)
```

### Request Examples
```dart
// Login Request
{
  "email": "user@example.com",
  "password": "SecurePass123"
}

// Login Response
{
  "success": true,
  "message": "Login successful",
  "access_token": "eyJ0eXAiOiJKV1QiLCJhbGc...",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "created_at": "2025-08-15T10:30:00Z"
  }
}
```

## 🚀 Build Commands

### Development Builds
```bash
# Hot reload development
flutter run -d chrome --hot

# Debug mode with verbose output
flutter run -d chrome --verbose

# Profile mode for performance testing
flutter run -d chrome --profile
```

### Production Builds
```bash
# Android APK
flutter build apk --release

# Android App Bundle (for Play Store)
flutter build appbundle --release

# iOS App (requires macOS and Xcode)
flutter build ios --release

# Web (static files)
flutter build web --release

# Windows executable
flutter build windows --release
```

## 🔧 Testing Commands

### Unit Tests
```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test file
flutter test test/widget_test.dart
```

### Integration Tests
```bash
# Run integration tests
flutter drive --target=test_driver/app.dart
```

### Analysis and Linting
```bash
# Analyze code quality
flutter analyze

# Format code
flutter format lib/

# Check outdated packages
flutter pub outdated
```

## 🐛 Troubleshooting

### Common Issues & Solutions

#### 1. Backend Connection Failed
```bash
# Check if Flask is running
curl http://127.0.0.1:5000/auth/login

# Fix: Start Flask backend
cd ../flask-auth-app
python3 src/app.py
```

#### 2. CORS Issues (Web)
```bash
# Run with specific web renderer
flutter run -d chrome --web-renderer html

# Or use canvaskit renderer
flutter run -d chrome --web-renderer canvaskit
```

#### 3. Android Emulator Connection
```bash
# Use emulator IP instead of localhost
# In auth_service.dart, change:
static const String baseUrl = 'http://10.0.2.2:5000';
```

#### 4. Build Errors
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter build web --release
```

#### 5. Permission Issues (Mobile)
```bash
# Check android/app/src/main/AndroidManifest.xml
<uses-permission android:name="android.permission.INTERNET" />
```

## 📊 Performance Optimization

### App Size Optimization
```bash
# Analyze app size
flutter build apk --analyze-size

# Build with tree shaking
flutter build web --release --tree-shake-icons
```

### Memory Management
```bash
# Profile memory usage
flutter run --profile -d chrome
```

## 🔒 Security Features

- **JWT Token Security** - Secure token storage and handling
- **Input Validation** - Client and server-side validation
- **HTTPS Support** - Ready for production HTTPS
- **XSS Protection** - Safe HTML rendering
- **CSRF Protection** - Token-based request validation

## 📱 Device-Specific Setup

### Android Development
```bash
# Accept Android licenses
flutter doctor --android-licenses

# Create new emulator
flutter emulators --create

# List available emulators
flutter emulators
```

### iOS Development (macOS only)
```bash
# Install CocoaPods
sudo gem install cocoapods

# Setup iOS dependencies
cd ios && pod install && cd ..

# Open in Xcode
open ios/Runner.xcworkspace
```

### Web Development
```bash
# Enable web support
flutter config --enable-web

# Run with specific port
flutter run -d chrome --web-port 8080
```

## 📝 Development Workflow

### 1. Feature Development
```bash
# Create feature branch
git checkout -b feature/new-authentication

# Make changes and test
flutter run -d chrome

# Run tests
flutter test

# Format and analyze
flutter format lib/
flutter analyze
```

### 2. Code Quality Checks
```bash
# Pre-commit checks
flutter analyze
flutter test
flutter format --set-exit-if-changed lib/
```

### 3. Deployment Preparation
```bash
# Version bump in pubspec.yaml
version: 1.0.1+2

# Build for production
flutter build web --release
flutter build apk --release
```

## 🌟 Advanced Features

### Hot Reload Development
```bash
# Start with hot reload
flutter run -d chrome --hot

# Hot restart (full app restart)
r

# Hot reload (preserve state)
R
```

### Performance Monitoring
```bash
# Profile performance
flutter run --profile -d chrome

# Debug performance
flutter run --debug -d chrome
```

## 📋 Deployment Checklist

- [ ] Backend API is running and accessible
- [ ] All tests are passing
- [ ] Code is formatted and analyzed
- [ ] Version numbers are updated
- [ ] Production builds are tested
- [ ] HTTPS certificates are configured (production)
- [ ] Environment variables are set
- [ ] Database is backed up (production)

---

## 🎉 You're Ready to Go!

Your Flutter authentication app is now fully configured with:
- ✅ **JWT Authentication** with persistent sessions
- ✅ **Cross-platform** support for all major platforms
- ✅ **Responsive design** that works on any screen size
- ✅ **Modern UI** with Material Design 3
- ✅ **Production-ready** build system

### Quick Start Commands:
```bash
# Start everything in 3 commands:
cd ../flask-auth-app && python3 src/app.py &
cd ../fronted && flutter clean && flutter pub get
flutter run -d chrome
```

**Happy coding! 🚀**

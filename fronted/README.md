# Flutter Authentication App

A cross-platform Flutter application that connects to a Flask Python backend for user authentication.

## 🚀 Features

- ✅ **Responsive Design** - Works on Mobile, Tablet, and Web
- ✅ **Cross-Platform** - Android, iOS, and Web support
- ✅ **3 Main Pages**:
  - **Login Page** - User authentication
  - **Register Page** - User registration
  - **Home Page** - Welcome screen and user list
- ✅ **Flask Backend Integration** - Connects to Python Flask API
- ✅ **Material Design 3** - Modern UI components
- ✅ **Form Validation** - Email and password validation
- ✅ **User Management** - View all registered users

## 📱 Screenshots & Features

### Login Page
- Email and password input
- Form validation
- Responsive design
- Navigation to register page

### Register Page
- Email, password, and confirm password
- Strong password validation
- Success/error messages
- Navigation to login page

### Home Page
- Welcome message on successful login
- User profile display
- List of all users from backend
- Logout functionality
- Responsive layout (mobile/desktop)

## 🛠️ Setup Instructions

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Python Flask backend running on port 3000
- Android Studio/VS Code with Flutter extensions

### 1. Install Dependencies
```bash
cd fronted
flutter pub get
```

### 2. Configure Backend URL

Edit `lib/services/auth_service.dart` and set the correct backend URL:

```dart
// For Android emulator
static const String baseUrl = 'http://10.0.2.2:3000';

// For iOS simulator or web
static const String baseUrl = 'http://localhost:3000';

// For physical device (replace with your computer's IP)
static const String baseUrl = 'http://192.168.1.100:3000';
```

### 3. Start Flask Backend
Make sure your Flask backend is running:
```bash
cd ../flask-auth-app
source venv/bin/activate
cd src
python app.py
```

### 4. Run Flutter App

#### For Web:
```bash
flutter run -d chrome
```

#### For Android:
```bash
flutter run -d android
```

#### For iOS:
```bash
flutter run -d ios
```

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point and routing
├── models/
│   └── user_model.dart      # User data model
├── pages/
│   ├── login_page.dart      # Login screen
│   ├── register_page.dart   # Registration screen
│   └── home_page.dart       # Home/dashboard screen
├── services/
│   └── auth_service.dart    # API service for backend calls
└── widgets/
    └── responsive_container.dart # Responsive layout widgets
```

## 🌐 API Integration

The app connects to the following Flask backend endpoints:

- `POST /auth/login` - User login
- `POST /auth/register` - User registration  
- `GET /api/users` - Get all users (public endpoint)
- `GET /auth/profile` - Get user profile (with JWT token)

## 📱 Responsive Design

### Mobile (< 600px)
- Single column layout
- Bottom navigation
- Touch-friendly buttons
- Optimized form inputs

### Tablet (600px - 1200px)
- Centered card layout
- Larger form elements
- Better use of screen space

### Desktop (> 1200px)
- Sidebar navigation
- Multi-column layout
- Desktop-optimized interactions

## 🎨 Theming

The app uses Material Design 3 with:
- Primary color: Blue
- Responsive typography
- Dark/light theme support
- Consistent spacing and elevation

## 🔐 Security Features

- Form validation on all inputs
- Password strength requirements
- JWT token handling
- Secure API communication
- Input sanitization

## 🚀 Building for Production

### Android APK:
```bash
flutter build apk --release
```

### iOS IPA:
```bash
flutter build ios --release
```

### Web:
```bash
flutter build web --release
```

## 🔧 Troubleshooting

### Common Issues:

1. **Network Error**
   - Check if Flask backend is running
   - Verify correct IP address in auth_service.dart
   - Check firewall settings

2. **CORS Issues (Web)**
   - Add CORS headers to Flask backend
   - Use `flutter run -d chrome --web-renderer html`

3. **Android Emulator Connection**
   - Use `10.0.2.2` instead of `localhost`
   - Ensure emulator has internet access

4. **iOS Simulator Issues**
   - Use `localhost` for iOS simulator
   - Check iOS simulator network settings

## 📝 Development Notes

- The app is designed to work without Firebase Auth
- All authentication is handled by the Flask backend
- State management is done with basic setState
- No local data persistence (stateless design)
- Ready for production deployment

## 🤝 Contributing

1. Follow Flutter code style guidelines
2. Add proper error handling
3. Test on multiple screen sizes
4. Update this README for any new features

---

**Your Flutter app is ready to go! 🎉**

The app provides a complete authentication flow with responsive design for all platforms.

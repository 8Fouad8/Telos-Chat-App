# Telos Chat App

A Flutter-based real-time messaging application powered by Firebase. Telos Chat App enables users to communicate seamlessly with authentication, cloud-based message storage, and an intuitive user interface.

## 📱 Project Overview

Telos Chat App is a modern mobile chat application built with Flutter and Firebase. It provides users with a secure and reliable platform to send and receive messages in real-time. The app features a clean design with a nature-inspired color palette and comprehensive user authentication.

## ✨ Features

- **User Authentication**: Secure login and registration using Firebase Authentication
- **Real-time Messaging**: Send and receive messages instantly via Cloud Firestore
- **User Profiles**: Create and manage user accounts
- **Responsive UI**: Beautiful, intuitive interface with custom widgets
- **Cross-Platform**: Available on Android, iOS, Web, Windows, macOS, and Linux
- **Custom Fonts**: Uses Pacifico font family for a unique design aesthetic
- **Error Handling**: Comprehensive error handling and user feedback with snackbars

## 🛠️ Technologies Used

### Frontend
- **Flutter**: Cross-platform mobile framework
- **Dart**: Programming language for Flutter
- **Material Design**: UI components and design principles

### Backend & Services
- **Firebase Core**: Firebase initialization and configuration
- **Firebase Authentication**: User authentication and account management
- **Cloud Firestore**: Real-time database for message storage
- **Firebase Android Plugin**: Native Android integration

### Dependencies
```yaml
dependencies:
  flutter:
  firebase_core: ^4.2.1
  firebase_auth: ^6.1.2
  cloud_firestore: ^6.1.0
  modal_progress_hud_nsn: ^0.5.1
  cupertino_icons: ^1.0.8
```

## 📁 Project Structure

```
lib/
├── main.dart                    # Application entry point
├── constants.dart               # Color palette and constants
├── color_pallette.dart          # Theme configuration
├── firebase_options.dart        # Firebase configuration
├── Pages/
│   ├── landing_page.dart        # Main chat interface
│   ├── login_page.dart          # User login screen
│   └── register_page.dart       # User registration screen
├── Models/
│   └── message.dart             # Message data model
├── Widgets/
│   ├── bubble_chat.dart         # Chat message bubble widget
│   ├── custom_button.dart       # Reusable button component
│   └── custom_text_form_field.dart # Custom text input widget
└── Helper/
    ├── record_func.dart         # Message recording utilities
    └── show_snackbar.dart       # Snackbar notification helper
```

## 🎨 Color Palette

The app uses a nature-inspired color scheme:
- **Primary Color**: `#32a250` (Forest Green)
- **Secondary Color**: `#72c551` (Light Green)
- **Accent Color**: `#b5dfae` (Sage Green)
- **Grey Color**: `#474c47` (Dark Grey)
- **Background**: `#FFFFFF` (White)

## 🚀 Getting Started

### Prerequisites
- Flutter SDK: ^3.8.1
- Dart SDK: ^3.8.1
- Firebase account with a configured project
- Android Studio or Xcode for emulator/device testing

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/8Fouad8/Telos-Chat-App.git
   cd Telos-Chat-App
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Ensure `google-services.json` is placed in `android/app/`
   - Verify Firebase configuration in `lib/firebase_options.dart`

4. **Run the application**
   ```bash
   flutter run
   ```

## 📲 Building for Production

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 🔐 Security

- User passwords are handled securely through Firebase Authentication
- Messages are stored encrypted in Cloud Firestore
- API keys and sensitive data are managed through Firebase configuration
- No sensitive credentials are stored in source code

## 📝 Main Components

### Pages
- **LandingPage**: Main chat interface where users can view and send messages
- **LoginPage**: Authentication screen for existing users
- **RegisterPage**: Account creation screen for new users

### Models
- **Message**: Data model representing a chat message with properties like sender, content, and timestamp

### Widgets
- **BubbleChat**: Displays individual messages in chat bubbles
- **CustomButton**: Reusable button with consistent styling
- **CustomTextFormField**: Custom text input with validation

## 🐛 Known Issues & Future Enhancements

- Voice message recording functionality (in progress)
- User presence indicators
- Message search functionality
- User blocking/reporting features
- Message reactions and emoji support
- Group chat capabilities

## 📄 Screenshots

![TelosAppDesign](https://github.com/user-attachments/assets/81b10b96-50e0-4d2c-8176-5d17c3ddb59d)


## 👤 Author

**Fouad** - [GitHub](https://github.com/8Fouad8)

## 📞 Support

For issues, questions, or contributions, please open an issue on the GitHub repository.

## 🔗 Resources

- [Flutter Documentation](https://flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Dart Documentation](https://dart.dev/)

---

**Version**: 1.0.0+1

**Last Updated**: December 2025

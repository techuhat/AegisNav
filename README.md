# AegisNav - Tactical Navigation Dashboard

A sophisticated Flutter-based tactical navigation and vehicle monitoring dashboard designed for defense and security operations.

## 🚀 Features

- **Real-time Vehicle Tracking**: Monitor multiple vehicles with live location updates
- **Interactive Map Interface**: Tactical map view with custom markers and routing
- **Analytics Dashboard**: Comprehensive data visualization and mission statistics
- **Alert System**: Real-time notifications for critical events
- **Network Monitoring**: Track node status and network health
- **Dark Theme UI**: Military-grade interface optimized for tactical operations

## 🌐 Live Demo

Visit the live web application: [AegisNav Dashboard](https://techuhat.github.io/AegisNav/)

*Website will be live in 2-3 minutes after enabling GitHub Pages*

## 📱 Platforms

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 🛠️ Built With

- **Flutter** - Cross-platform UI framework
- **Dart** - Programming language
- **Google Fonts** - Typography

## 🏗️ Project Structure

```
lib/
├── core/
│   ├── theme/          # App theming and colors
│   ├── utils/          # Utility functions
│   └── widgets/        # Reusable widgets
├── models/             # Data models
│   ├── alert.dart
│   ├── node_status.dart
│   └── vehicle_status.dart
├── screens/            # App screens
│   ├── dashboard/      # Main dashboard
│   ├── analytics/      # Analytics view
│   ├── alerts/         # Alerts management
│   ├── auth/           # Authentication
│   ├── settings/       # App settings
│   └── splash/         # Splash screen
├── services/           # Business logic
│   ├── data_service.dart
│   ├── location_service.dart
│   └── network_service.dart
└── main.dart          # App entry point
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.8.1)
- Dart SDK
- Android Studio / VS Code
- Git

### Installation

1. Clone the repository
```bash
git clone https://github.com/techuhat/AegisNav.git
cd AegisNav
```

2. Install dependencies
```bash
flutter pub get
```

3. Run the app
```bash
# For mobile
flutter run

# For web
flutter run -d chrome

# For desktop
flutter run -d windows
flutter run -d macos
flutter run -d linux
```

### Build for Production

**Android APK:**
```bash
flutter build apk --release
```

**Web:**
```bash
flutter build web --release --base-href "/AegisNav/"
```

**Windows:**
```bash
flutter build windows --release
```

## 🌐 Deploy to GitHub Pages

This project is configured for automatic deployment to GitHub Pages:

1. Push your code to GitHub ✅ (Done!)
2. Go to repository Settings → Pages
3. Under "Build and deployment", select "GitHub Actions" as the source
4. Push to main branch - automatic deployment will trigger
5. Your site will be live at `https://techuhat.github.io/AegisNav/`

The GitHub Actions workflow will automatically build and deploy your app on every push to the main branch.

## 📸 Screenshots

[Add your screenshots here]

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License.

## 👥 Authors

- Built for PixelVerse Hackathon

## 🙏 Acknowledgments

- Built for PixelVerse Hackathon
- Inspired by tactical military interfaces
- Flutter community for excellent documentation

---

Made with ❤️ using Flutter

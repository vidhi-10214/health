# Health Sync App 🏥

A beautiful cross-platform Flutter app that syncs with Google Fit (Android) and Apple HealthKit (iOS) to display your health metrics in an elegant interface.

## ✨ Features

- 📊 Real-time health data synchronization
- 🎯 Daily goals tracking (Steps, Calories, Distance, Sleep)
- 📈 Weekly activity charts
- 💪 Health metrics (Heart Rate, Blood Pressure, Weight)
- 🎨 Beautiful Material Design UI
- 🔄 Pull to refresh data
- 📱 Works on both Android and iOS

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Android Studio / Xcode
- Google Fit app (Android) / Health app (iOS)

### Installation

1. Clone the repository:
```bash
git clone <your-repo-url>
cd health_sync_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. For iOS, install pods:
```bash
cd ios
pod install
cd ..
```

### Android Setup

1. Open `android/app/src/main/AndroidManifest.xml`
2. All permissions are already configured
3. Minimum SDK version: 26 (Android 8.0)

### iOS Setup

1. Open `ios/Runner.xcworkspace` in Xcode
2. Enable HealthKit capability:
    - Select Runner target
    - Go to "Signing & Capabilities"
    - Click "+ Capability"
    - Add "HealthKit"
3. All permissions are already configured in Info.plist

### Run the App
```bash
flutter run
```

## 📱 Health Data Types Supported

- Steps
- Heart Rate
- Distance
- Calories Burned
- Sleep Duration
- Weight
- Height
- Blood Oxygen
- Blood Pressure
- Blood Glucose
- Water Intake
- Workouts

## 🎨 App Structure
```
lib/
├── config/
│   ├── app_theme.dart          # App theming and colors
│   └── constants.dart          # App constants
├── models/
│   └── health_data_model.dart  # Data models
├── providers/
│   └── health_provider.dart    # State management
├── screens/
│   └── home_screen.dart        # Main screen
├── services/
│   └── health_service.dart     # Health data service
├── utils/
│   └── formatters.dart         # Utility formatters
├── widgets/
│   ├── circular_progress_card.dart
│   ├── health_metric_card.dart
│   └── steps_chart_widget.dart
└── main.dart                   # App entry point
```

## 🔧 Troubleshooting

### Android
- If health data is not showing, make sure Google Fit app is installed and has collected data
- Grant all permissions when prompted

### iOS
- If health data is not showing, open Health app and check if data exists
- Grant health permissions when prompted
- HealthKit only works on real devices, not simulators

## 📦 Dependencies

- `health: ^10.2.0` - Google Fit & HealthKit integration
- `provider: ^6.1.1` - State management
- `fl_chart: ^0.66.2` - Beautiful charts
- `font_awesome_flutter: ^10.6.0` - Icons
- `intl: ^0.19.0` - Date formatting
- `permission_handler: ^11.1.0` - Permissions
- `shimmer: ^3.0.0` - Loading animations

## 📄 License

This project is licensed under the MIT License.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📞 Support

For issues and questions, please open an issue on GitHub.

---

Made with ❤️ using Flutter
# Cropify - Flutter Version

A Flutter application for crop recommendation using machine learning prediction.

## Features

- 🌱 Crop prediction based on soil and environmental parameters
- 🌙 Dark/Light theme toggle
- 📱 Modern Material Design UI
- ✅ Input validation with range checking
- 📊 Real-time prediction results
- 🚀 Cross-platform support (Android, iOS, Web)

## Prerequisites

Before running this application, make sure you have the following installed:

1. **Flutter SDK** (version 3.0.0 or higher)
2. **Android Studio** or **VS Code** with Flutter extensions
3. **Android SDK** (API level 21 or higher) - for Android development
4. **An Android emulator** or **physical device** - for Android testing

## Installation

1. **Clone or download this project**

2. **Navigate to the project directory**
   ```bash
   cd Cropify-main
   ```

3. **Install Flutter dependencies**
   ```bash
   flutter pub get
   ```

4. **Verify Flutter installation**
   ```bash
   flutter doctor
   ```

## Running the Application

### Method 1: Using Flutter CLI

1. **For Web (Recommended for quick testing):**
   ```bash
   flutter run -d chrome
   ```

2. **For Android Emulator:**
   ```bash
   flutter emulators --launch Pixel_7_API_34
   flutter run
   ```

3. **For Physical Android Device:**
   ```bash
   flutter run
   ```

### Method 2: Using Android Studio

1. Open the project in Android Studio
2. Select your target device/emulator
3. Click the "Run" button or press `Shift + F10`

### Method 3: Using VS Code

1. Open the project in VS Code
2. Install the Flutter extension if not already installed
3. Press `F5` or use the Run and Debug panel

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── screens/
│   ├── splash_screen.dart    # Splash screen with logo
│   └── home_screen.dart      # Main crop prediction screen
└── services/
    └── crop_predictor_service.dart  # Crop prediction logic

assets/
├── images/                   # App images and icons
└── models/                   # ML model file (for future use)
```

## Input Parameters

The app requires the following soil and environmental parameters:

1. **Nitrogen** (0-140 Kg/ha)
2. **Phosphorus** (5-145 Kg/ha)
3. **Potassium** (5-205 Kg/ha)
4. **Temperature** (8.8-44 °C)
5. **Humidity** (14-100 %)
6. **pH value** (3.5-10)
7. **Rainfall** (20-300 mm)

## Supported Crops

The model can predict the following 22 crops:
- Apple, Banana, Blackgram, Chickpea, Coconut
- Coffee, Cotton, Grapes, Jute, Kidneybeans
- Lentil, Maize, Mango, Mothbeans, Mungbean
- Muskmelon, Orange, Papaya, Pigeonpeas
- Pomegranate, Rice, Watermelon

## Current Implementation

This version uses a simplified rule-based prediction system that works across all platforms including web. The prediction logic is based on input parameter ranges and provides realistic crop recommendations.

## Future Enhancements

- Integration with TensorFlow Lite for more accurate ML predictions
- Offline model support for mobile platforms
- Enhanced UI animations and transitions
- Data persistence for prediction history

## Troubleshooting

### Common Issues

1. **Flutter not found**
   - Make sure Flutter is installed and added to your PATH
   - Run `flutter doctor` to verify installation

2. **Dependencies not found**
   - Run `flutter pub get` to install dependencies
   - Check your internet connection

3. **Web platform not supported**
   - Run `flutter create --platforms=web .` to add web support

4. **Android build issues**
   - Make sure Android SDK is properly configured
   - Check that your target device supports API level 21 or higher

### Build Commands

```bash
# Clean build
flutter clean
flutter pub get

# Build for Android
flutter build apk

# Build for Android (debug)
flutter build apk --debug

# Build for Web
flutter build web

# Run with verbose output
flutter run -v
```

## Dependencies

- **flutter**: Core Flutter framework
- **cupertino_icons**: iOS-style icons
- **flutter_lints**: Code linting and formatting

## License

This project is converted from a React Native application to Flutter for educational purposes.

## Contributing

Feel free to submit issues and enhancement requests! 
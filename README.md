# Voice Notes App 

A beautiful, feature-rich Flutter application for recording voice notes and converting them to text. Built with modern design principles and state-of-the-art Flutter practices.

## Features

### Core Features
- **Voice Recording**: Press and hold the microphone button to record your voice notes
- **Speech-to-Text**: Real-time conversion of speech to text using the `speech_to_text` package
- **Local Storage**: All notes are stored locally using Hive database for fast access
- **Search & Filter**: Powerful search functionality to find notes by title or content
- **Edit Notes**: Edit existing notes at any time
- **Delete Notes**: Remove notes you no longer need
- **Dark Mode**: Full dark mode support with smooth theme switching

### Additional Features
- **Timestamps**: Every note includes creation and update timestamps
- **Real-time Feedback**: Visual indicators for recording status
- **Toast Notifications**: Success/error messages for user actions

## 📱 Screenshots Preview

The app features:
- **Home Screen**: Beautiful recording interface with animated mic button
- **Notes Screen**: Organized list of all saved notes with search capability
- **Edit Dialog**: Easy to use dialog for editing note content
- **Delete Confirmation**: Prevents accidental deletion of notes

## Tech Stack

- **Framework**: Flutter (Dart)
- **State Management**: GetX
- **Local Database**: Hive
- **Speech Recognition**: speech_to_text
- **Additional**: intl, uuid, path_provider

## Installation

### Prerequisites
- Flutter SDK 3.0 or higher
- Dart 3.0 or higher
- Android Studio / VS Code with Flutter extension

### Step 1: Clone or Download Project
```bash
git clone <https://github.com/MSaqlain46/voice_notes_app>
cd voice_notes
```

### Step 2: Get Dependencies
```bash
flutter pub get
```

### Step 3: Generate Hive Adapters (Optional)
If you modify the VoiceNote model, regenerate the adapter:
```bash
flutter pub run build_runner build
```

### Step 4: Run the App
```bash
flutter run
```

For web:
```bash
flutter run -d chrome
```

## Project Structure

```
voice_notes/
├── lib/
│   ├── main.dart                 # App entry point & theme setup
│   ├── controller                # GetX controller for state management
│   ├── screens/
│   │   ├── home_screen.dart      # Voice recording interface
│   │   └── notes.dart            # Notes list with search
│   └── models/
│       └── voice_note.dart       # VoiceNote model (in main.dart)
├── pubspec.yaml                  # Dependencies
└── README.md                      # This file
```

## Usage Guide

### Creating a Note

1. **Enter Title**: Type a title for your note (e.g., "Meeting Notes")
2. **Record Voice**: 
   - Long-press the blue microphone button to start recording
   - Release to stop recording
   - Your voice will be converted to text in real-time
3. **Add Content**: Edit the transcribed text if needed
4. **Save**: Click the "Save Note" button

### Managing Notes

1. **View All Notes**: Click the notes icon in the top-right corner
2. **Search**: Use the search bar to filter notes by title or content
3. **View Details**: Tap a note card to see full content
4. **Edit**: Tap the note and click "Edit" or use the menu icon
5. **Delete**: Tap the note and click "Delete" or use the menu icon

### Dark Mode

- Toggle dark mode using the icon in the top-right corner of the home screen
- Your preference is not persisted (resets on app restart)

## 🔧 Configuration

### Customize Colors
Edit the color scheme in `main.dart`:
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: const Color(0xFF6366F1), // Change this color
),
```

### Adjust Recording Duration
In `app_controller.dart`, modify the `listenFor` duration:
```dart
await speechToText.listen(
  onResult: onSpeechResult,
  listenFor: const Duration(minutes: 5), // Change duration here
  pauseFor: const Duration(seconds: 3),
);
```

## 📱 Platform-Specific Setup

### Android
Add the following permissions to `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.INTERNET" />
```

### iOS
Add the following to `ios/Runner/Info.plist`:
```xml
<key>NSMicrophoneUsageDescription</key>
<string>This app needs microphone access to record voice notes.</string>
<key>NSSpeechRecognitionUsageDescription</key>
<string>This app needs speech recognition to convert voice to text.</string>
```

### Web
Speech recognition on web requires HTTPS and may have limited browser support.

## Performance Tips

1. **Database Optimization**: Hive is optimized for mobile devices
2. **State Management**: GetX is lightweight and efficient
3. **Image Caching**: Use cached images where possible
4. **Build Modes**: Always test with release mode:
   ```bash
   flutter run --release
   ```

## Troubleshooting

### Speech Recognition Not Working
- Check if microphone permissions are granted
- Ensure internet connection (for some devices)
- Verify speech recognition is available in your language

### Notes Not Saving
- Check available storage space
- Verify Hive initialization in main.dart
- Check console for error messages

### Dark Mode Not Working
- Ensure `isDarkMode` observable is being updated
- Check if GetMaterialApp is using the correct themeMode

## Contributing

Feel free to fork and submit pull requests for improvements!

## License

This project is open source and available under the MIT License.

# Voice Notes App 

A beautiful, feature-rich Flutter application for recording voice notes and converting them to text. Built with modern design principles and state-of-the-art Flutter practices.

## Features

### Core Features
- **Voice Recording**: Press and hold the microphone button to record your voice notes
- **Speech-to-Text**: Real-time conversion of speech to text using the `speech_to_text` package
- **Local Storage**: All notes are stored locally using Hive database for fast access
- **Search & Filter**: Powerful search functionality to find notes by title or content
- **Edit Notes**: Edit existing notes at any time
- **Delete Notes**: Remove notes you no longer need
- **Dark Mode**: Full dark mode support with smooth theme switching

### Additional Features
- **Timestamps**: Every note includes creation and update timestamps
- **Real-time Feedback**: Visual indicators for recording status
- **Toast Notifications**: Success/error messages for user actions

## 📱 Screenshots Preview

The app features:
- **Home Screen**: Beautiful recording interface with animated mic button
- **Notes Screen**: Organized list of all saved notes with search capability
- **Edit Dialog**: Easy to use dialog for editing note content
- **Delete Confirmation**: Prevents accidental deletion of notes

## Tech Stack

- **Framework**: Flutter (Dart)
- **State Management**: GetX
- **Local Database**: Hive
- **Speech Recognition**: speech_to_text
- **Additional**: intl, uuid, path_provider

## Installation

### Prerequisites
- Flutter SDK 3.0 or higher
- Dart 3.0 or higher
- Android Studio / VS Code with Flutter extension

### Step 1: Clone or Download Project
```bash
git clone <https://github.com/MSaqlain46/voice_notes_app>
cd voice_notes
```

### Step 2: Get Dependencies
```bash
flutter pub get
```

### Step 3: Generate Hive Adapters (Optional)
If you modify the VoiceNote model, regenerate the adapter:
```bash
flutter pub run build_runner build
```

### Step 4: Run the App
```bash
flutter run
```

For web:
```bash
flutter run -d chrome
```

## Project Structure

```
voice_notes/
├── lib/
│   ├── main.dart                 # App entry point & theme setup
│   ├── controller                # GetX controller for state management
│   ├── screens/
│   │   ├── home_screen.dart      # Voice recording interface
│   │   └── notes.dart            # Notes list with search
│   └── models/
│       └── voice_note.dart       # VoiceNote model (in main.dart)
├── pubspec.yaml                  # Dependencies
└── README.md                      # This file
```

## Usage Guide

### Creating a Note

1. **Enter Title**: Type a title for your note (e.g., "Meeting Notes")
2. **Record Voice**: 
   - Long-press the blue microphone button to start recording
   - Release to stop recording
   - Your voice will be converted to text in real-time
3. **Add Content**: Edit the transcribed text if needed
4. **Save**: Click the "Save Note" button

### Managing Notes

1. **View All Notes**: Click the notes icon in the top-right corner
2. **Search**: Use the search bar to filter notes by title or content
3. **View Details**: Tap a note card to see full content
4. **Edit**: Tap the note and click "Edit" or use the menu icon
5. **Delete**: Tap the note and click "Delete" or use the menu icon

### Dark Mode

- Toggle dark mode using the icon in the top-right corner of the home screen
- Your preference is not persisted (resets on app restart)

## 🔧 Configuration

### Customize Colors
Edit the color scheme in `main.dart`:
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: const Color(0xFF6366F1), // Change this color
),
```

### Adjust Recording Duration
In `app_controller.dart`, modify the `listenFor` duration:
```dart
await speechToText.listen(
  onResult: onSpeechResult,
  listenFor: const Duration(minutes: 5), // Change duration here
  pauseFor: const Duration(seconds: 3),
);
```

## 📱 Platform-Specific Setup

### Android
Add the following permissions to `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.INTERNET" />
```

### iOS
Add the following to `ios/Runner/Info.plist`:
```xml
<key>NSMicrophoneUsageDescription</key>
<string>This app needs microphone access to record voice notes.</string>
<key>NSSpeechRecognitionUsageDescription</key>
<string>This app needs speech recognition to convert voice to text.</string>
```

### Web
Speech recognition on web requires HTTPS and may have limited browser support.

## Performance Tips

1. **Database Optimization**: Hive is optimized for mobile devices
2. **State Management**: GetX is lightweight and efficient
3. **Image Caching**: Use cached images where possible
4. **Build Modes**: Always test with release mode:
   ```bash
   flutter run --release
   ```

## Troubleshooting

### Speech Recognition Not Working
- Check if microphone permissions are granted
- Ensure internet connection (for some devices)
- Verify speech recognition is available in your language

### Notes Not Saving
- Check available storage space
- Verify Hive initialization in main.dart
- Check console for error messages

### Dark Mode Not Working
- Ensure `isDarkMode` observable is being updated
- Check if GetMaterialApp is using the correct themeMode

## Contributing

Feel free to fork and submit pull requests for improvements!

## License

This project is open source and available under the MIT License.


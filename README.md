# GuitarPitch - Professional Guitar Tuner

A professional-grade guitar tuning app with YIN+FFT algorithm, designed to rival GuitarTuna.

## Features

### Tuning Core
- **Auto Tuning**: Automatically detect string and pitch without manual switching
- **Manual Tuning**: Select specific string for precise calibration
- **Precision Mode**: Professional YIN+FFT algorithm with 0.1 cent accuracy
- **Noise Reduction**: Suppress environmental noise for stable recognition
- **Reference Pitch**: A4=440Hz (default), 432Hz, 442Hz, or custom

### Multi-Instrument Support
- Guitar (12+ tunings: Standard EADGBE, Drop D, Open G, DADGAD, etc.)
- Ukulele (Standard, Soprano, Concert, Tenor, Baritone)
- Bass (4-string, 5-string)
- Violin/Viola/Cello

### Visual Feedback
- Dynamic guitar headstock with real-time string highlighting
- Precision dial with needle indicator
- Real-time spectrum analyzer
- Color-coded feedback: Green (tuned), Red (flat), Orange (sharp)
- Vibration + sound confirmation when tuned

### Tools
- **Metronome**: 40-240 BPM with multiple rhythms (4/4, 3/4, 6/8, 2/4)
- **Reference Pitch**: Play standard pitches for each string
- **Chord Library**: Common chords with finger positions

## Tech Stack
- Flutter 3.22+ (Dart)
- Riverpod for state management
- flutter_sound for audio recording
- audioplayers for sound playback
- flutter_vibrate for haptic feedback
- permission_handler for permissions

## Getting Started

### Prerequisites
- Flutter SDK 3.22+
- Android Studio / Xcode
- iOS 14.0+ / Android 8.0+

### Installation
```bash
# Clone the repository
git clone https://github.com/example/guitarpitch.git

# Navigate to project
cd guitarpitch

# Install dependencies
flutter pub get

# Run on Android
flutter run

# Run on iOS
flutter run -d ios
```

## Building for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Project Structure
```
lib/
├── audio/           # Audio processing modules
│   ├── audio_processor.dart
│   ├── yin_algorithm.dart
│   └── fft_processor.dart
├── data/            # Instrument configurations
│   └── instrument_config.dart
├── providers/       # State management
│   └── tuner_provider.dart
├── theme/           # App theming
│   └── app_theme.dart
├── utils/           # Utility functions
│   └── pitch_utils.dart
├── views/           # Screen views
│   ├── tuner_screen.dart
│   ├── metronome_screen.dart
│   ├── reference_pitch_screen.dart
│   ├── chords_screen.dart
│   └── main_navigation.dart
├── widgets/         # UI components
│   ├── guitar_head.dart
│   ├── tuner_dial.dart
│   └── spectrum_display.dart
└── main.dart
```

## License
MIT License

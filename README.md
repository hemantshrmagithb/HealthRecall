# HealthRecall

**Recall your health with confidence.**

HealthRecall is a premium, privacy-first iOS application designed for patient-centric health journaling and memory reflection. Built with a focus on minimalism and Apple-native aesthetics, it empowers users to track symptoms, energy levels, sleep patterns, and medication effects—all while keeping their sensitive data entirely on-device.

---

## 🚀 Key Features

### 📝 Health Memory Logging
Log your health experiences through a guided, multi-step card creation process:
- **Symptoms**: Record body area, sensation type, and intensity.
- **Energy & Sleep**: Track daily vitality and rest quality.
- **Medication**: Log medicine intake, relief levels, and side effects.
- **Triggers**: Identify environmental or context-based triggers.
- **Mental State**: Reflect on your emotional well-being.
- **Observations**: Add brief, factual notes.

### 🏥 Health Recall (Doctor View)
A specialized view designed for medical consultations. It provides a factual, aggregate summary of:
- Entry frequency (7, 14, and 28-day snapshots).
- Most common body areas affected.
- Top environmental triggers.
- Time-of-day symptom patterns.

### 🔐 Privacy & Security
- **Local-Only Storage**: All data is stored securely on your device. No cloud syncing, no trackers, and no third-party data collection.
- **Offline Functionality**: Works entirely without an internet connection.
- **Data Export**: Generate extensive, professional health reports to share with your healthcare providers.

### 🎨 Premium User Experience
- **Apple-Native Design**: Follows iOS design guidelines for a familiar and premium feel.
- **Dynamic Adaptivity**: Supports Dark Mode out of the box.
- **Haptic Excellence**: Subtle haptic feedback for a tactile interface.
- **Calm Mode**: A specialized accessibility feature to reduce visual intensity.

---

## 🛠 Technology Stack

- **Framework**: SwiftUI
- **Language**: Swift 6.0
- **Architecture**: MVVM (Model-View-ViewModel)
- **State Management**: `@Observable` macro and `@Environment`
- **Persistence**: `UserDefaults` (Internal JSON storage)
- **Platform**: iOS 17.0+ (Optimized for iPhone and iPad)

---

## 📂 Project Structure

- `App/`: Main entry point and environment configuration.
- `Features/`: Module-based features (Home, Doctor View, Onboarding, Profile, Settings).
- `Models/`: Pure data structures and enums.
- `Core/`: Global managers and system-wide logic (Haptics, AppEnvironment).
- `Utils/`: Helpers, Constants, and Report Generators.
- `DesignSystem/`: Reusable color palettes and UI tokens.

---

## 💻 Getting Started

### Prerequisites
- Xcode 15+ or Swift Playgrounds 4+
- iOS 17.0+ (Simulator or Physical Device)

### Installation
1. Download the `HealthRecall.swiftpm` package.
2. Open it with **Swift Playgrounds** on iPad/Mac or **Xcode**.
3. Run the app on your preferred destination.

---

## 📄 License
This project is developed for the Swift Student Challenge. All rights reserved.

---

*Made with ❤️ for better health awareness.*

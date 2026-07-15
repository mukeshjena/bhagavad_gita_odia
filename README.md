# ଶ୍ରୀମଦ୍ ଭଗବଦ୍ ଗୀତା (Bhagavad Gita Odia)

<div align="center">
  <img src="assets/images/app_logo.png" alt="App Logo" width="160" height="160" />
  <h3>A Premium, Blazingly Fast, Offline-First Bhagavad Gita Application in Odia</h3>
  <p>Built with Flutter, Clean Architecture, Riverpod, GoRouter, and Hive.</p>
</div>

---

## 🌟 Overview

**Bhagavad Gita Odia (`ଶ୍ରୀମଦ୍ ଭଗବଦ୍ ଗୀତା`)** is a production-ready mobile application designed to bring the sacred wisdom of all 18 Chapters and exactly 700 verses of the Bhagavad Gita to Odia readers worldwide. Engineered from the ground up for **zero lag, instant offline access, and stunning typography**, it provides a serene, distraction-free reading sanctuary.

---

## ✨ Key Features

- 📖 **Complete 18 Chapters & 700 Shlokas**: Fully curated, verified local dataset (`gita.json`) containing original Sanskrit verses, Odia transliteration, and lucid word-by-word/full Odia explanations.
- ⚡ **100% Offline-First & Instantaneous**: No loading spinners, no API calls, no network required. Powered by an in-memory singleton datasource and local Hive storage for sub-millisecond response times.
- 🎨 **Sacred & Modern Aesthetics**: Curated golden saffron (`#FF9900` / `#FFB300`) accents paired with both a warm light reading theme and a deep charcoal dark mode (`#181510`) designed to prevent eye strain during late-night study.
- 🔠 **Dynamic Typography & Font Scaling**: Easily adjust text sizing (`Small`, `Medium`, `Large`, `Extra Large`) right from the reading header or Settings screen for effortless reading by elders and youth alike.
- 🔖 **Smart Bookmarking & Reading Progress**: Bookmark meaningful shlokas into your personal collection and automatically resume right from your exact last-read verse every time you open the app.
- 🔍 **Instant Search & Chapter Navigation**: Quickly jump between chapters or search shlokas with zero lag.
- 📤 **Seamless Shloka Sharing**: Share beautifully formatted verses with Odia meanings directly to WhatsApp, Telegram, or social media via `share_plus`.

---

## 📱 Download & Installation (Android ARM64 Release)

We provide a lightweight, highly optimized **64-bit ARM Release APK** ready for direct installation on modern Android devices:

* **Download APK**: Check the `releases/` folder in this repository or navigate to our **[GitHub Releases page](../../releases)** to download `Bhagavad-Gita-Odia-arm64-v1.0.0.apk` (~17.7 MB).
* **Installation**: Simply transfer `Bhagavad-Gita-Odia-arm64-v1.0.0.apk` to your Android device, tap to open, and select **Install** (enable *Install from Unknown Sources* if prompted by your file manager).

---

## 🏗️ Clean Architecture & Tech Stack

The application strictly adheres to **Clean Architecture** principles, decoupling business logic from UI representation:

```
lib/
├── core/                # Core constants, theme definitions, GoRouter navigation, & local storage helpers
├── features/            # Feature-centric modules (Chapters, Verse reader, Bookmarks, Search, Settings)
│   ├── chapter/         # Chapter overview & verse list
│   ├── verse/           # Detailed Shloka reader with font scaling & bookmark actions
│   └── bookmarks/       # Saved shlokas management
└── shared/              # Reusable UI widgets & domain models (Chapter, Verse)
```

### Core Technologies
- **Framework**: [Flutter](https://flutter.dev/) (SDK ^3.10.7) & Dart
- **State Management**: [Riverpod (^2.6.1)](https://riverpod.dev/) for reactive, testable, and compile-safe state providers
- **Navigation**: [GoRouter (^15.1.3)](https://pub.dev/packages/go_router) for declarative type-safe routing
- **Persistence**: [Hive (^2.2.3)](https://pub.dev/packages/hive) for lightning-fast NoSQL bookmark storage & `shared_preferences` for theme/reading position persistence

---

## 🚀 Building from Source

### Prerequisites
- Flutter SDK (`>=3.10.7 <4.0.0`)
- Android Studio / VS Code with Flutter tooling configured

### 1. Clone & Install Dependencies
```powershell
git clone https://github.com/mukeshjena/bhagavad_gita_odia.git
cd bhagavad_gita_odia
flutter pub get
```

### 2. Generate Native Launcher Icons
If modifying `assets/images/app_logo.png`, regenerate native mipmap icons:
```powershell
dart run flutter_launcher_icons
```

### 3. Build Production Binaries

**For Direct Android Device Installation (ARM64 specifically):**
```powershell
flutter build apk --release --target-platform=android-arm64 --split-per-abi
# Output: build/app/outputs/flutter-apk/app-arm64-v8a-release.apk
```

**For Google Play Store Submission (Android App Bundle):**
```powershell
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

---

## 📄 License & Credits
Dedicated to the service of all seekers and Odia literature enthusiasts. Developed with clean architecture and robust engineering standards for long-term stability.

**Author**: [Mukesh Jena](https://github.com/mukeshjena)

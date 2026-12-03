# RedDonor (`red_donor_info_flutter`)

RedDonor is a cross-platform Flutter application for finding blood donors nearby, filtering donors, chatting directly with donors, and managing donor profiles.

- **Version:** `1.0.0+1`
- **Dart SDK:** `>=3.0.0 <4.0.0`
- **Android Package / Application ID:** `mr.vsolutions.can.red_donorinfo`

---

## Features

- **Authentication & Onboarding**
  - Splash session check, Sign In, Sign Up, OTP email verification, and Forgot Password flows
  - Secure token/session storage via `flutter_secure_storage` and `shared_preferences`
- **Donor Map & Search**
  - Interactive Google Maps view with marker clustering (`google_maps_cluster_manager`)
  - Current GPS location detection (`geolocator`) and Google Places autocomplete (`flutter_google_places_sdk`)
  - Filter donors, view donor details, submit/view reviews (`flutter_rating_bar`), and file complaints
- **Messaging**
  - Chat inbox list and 1-to-1 chat screen between users and donors
- **Profile & Settings**
  - Edit profile details and upload profile images (`image_picker`)
  - Change password, Rate App (`url_launcher`), Invite Friends (`share_plus`), and Terms & Conditions
- **Push Notifications**
  - Integrated with `firebase_core` and `firebase_messaging` (`NotificationService`)

---

## Tech Stack & Architecture

- **State Management:** `flutter_bloc` (`UserCubit` for user session + feature-level BLoCs)
- **Networking:** `dio`
- **Models & Codegen:** `equatable`, `freezed_annotation`, `json_annotation`, `build_runner`
- **Maps & Location:** `google_maps_flutter`, `google_maps_flutter_platform_interface`, `google_maps_cluster_manager` (local path package in `google_maps_cluster_manager-master/`), `geolocator`, `flutter_google_places_sdk`
- **Storage & Utilities:** `flutter_secure_storage`, `shared_preferences`, `url_launcher`, `share_plus`, `image_picker`, `fluttertoast`, `flutter_spinkit`

### Project Structure

```text
lib/
├── core/
│   ├── data/models/       # Shared response models
│   ├── network/           # Dio client, base service, API endpoints
│   ├── services/          # Firebase notification service
│   └── util/              # UserCubit, local storage, permissions, map & string helpers
├── features/
│   ├── auth/              # Login, signup, OTP verification, forgot password, splash
│   ├── chat/              # Conversations list and chat detail
│   ├── donor/             # Map, donor list, filter, reviews, complaints
│   └── profile/           # Edit profile, change password, settings
├── widgets/               # Reusable UI components
└── main.dart              # App entry point and named routes
```

---

## Platform Configuration

- **Android**
  - `compileSdk` / `targetSdkVersion`: `36`
  - Android Gradle Plugin: `8.9.1`
  - Kotlin: `2.1.0`
  - Java compatibility: `17`
- **iOS**
  - Minimum iOS deployment target: `15.0`

---

## Getting Started

### Prerequisites

- Flutter SDK (compatible with Dart `>=3.0.0 <4.0.0`)
- Android Studio / Android SDK (API 36) & Java 17
- Xcode & CocoaPods (for iOS builds)

### Setup

1. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

2. **Install iOS pods (macOS only):**
   ```bash
   cd ios && pod install && cd ..
   ```

3. **Firebase Configuration (Optional for local testing, required for push notifications):**
   - **Android:** Place your `google-services.json` in `android/app/` and uncomment `// apply plugin: 'com.google.gms.google-services'` in `android/app/build.gradle`.
   - **iOS:** Add `GoogleService-Info.plist` to `ios/Runner/` via Xcode.

4. **Code Generation (if modifying `@freezed` / `@JsonSerializable` models):**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

---

## Running & Building

```bash
# Run in debug mode
flutter run

# Build Android APK (release)
flutter build apk --release

# Build Android App Bundle (release)
flutter build appbundle --release

# Build iOS (macOS only)
flutter build ios --release
```

> **Note:** Release Android builds currently reference `signingConfigs.debug` in `android/app/build.gradle`. Configure your own `key.properties` and release keystore before publishing to Google Play.

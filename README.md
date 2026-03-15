# Expense Tracker (Flutter + Firebase)

A complete, beginner-friendly mobile expense tracker app built with **Flutter**, **Firebase Authentication**, and **Cloud Firestore**.

## Features

- Email/password authentication (login + register)
- Secure logout
- Add expense with:
  - amount
  - category (Food, Travel, Rent, Shopping, Other)
  - note
  - date
- Store all expenses in Firestore
- Every expense linked to logged-in user ID
- Expense list with edit + delete
- Dashboard with:
  - total expense for current month
  - total expense for today
  - category-wise monthly summary
- Provider state management
- Input validation
- Loading states and error handling
- Clean Material 3 UI + responsive layout

---

## Project Structure

```text
lib/
  main.dart
  models/
    expense.dart
  providers/
    auth_provider.dart
    expense_provider.dart
  screens/
    login_screen.dart
    main_navigation_screen.dart
    dashboard_screen.dart
    expenses_screen.dart
  services/
    firebase_auth_service.dart
    firebase_expense_service.dart
  widgets/
    expense_form_bottom_sheet.dart
    summary_card.dart
```

---

## Firebase Setup

1. Create a Firebase project from [Firebase Console](https://console.firebase.google.com/).
2. Enable **Authentication > Sign-in method > Email/Password**.
3. Create a **Cloud Firestore** database.
4. Add Android app in Firebase (package name example: `com.example.expense_tracker`).
5. Download `google-services.json` and place it at:

```text
android/app/google-services.json
```

6. (Optional, for iOS) download `GoogleService-Info.plist` and place it in `ios/Runner/`.

> This app uses `Firebase.initializeApp()` and expects platform Firebase config files.

---

## Firestore Data Model

Collection: `expenses`

Each document:

```json
{
  "userId": "firebase-auth-user-id",
  "amount": 120.50,
  "category": "Food",
  "note": "Lunch",
  "date": "Timestamp"
}
```

---

## Install Dependencies

```bash
flutter pub get
```

---

## Run App

```bash
flutter run
```

If multiple devices are connected:

```bash
flutter devices
flutter run -d <device_id>
```

---

## Build Release APK (Android)

### 1) Build APK

```bash
flutter build apk --release
```

Output:

```text
build/app/outputs/flutter-apk/app-release.apk
```

### 2) (Recommended) Split APK by ABI

```bash
flutter build apk --split-per-abi
```

Outputs:

- `app-armeabi-v7a-release.apk`
- `app-arm64-v8a-release.apk`
- `app-x86_64-release.apk`

### 3) Signing for production

For Play Store production, configure your keystore and signing config in Gradle. See official docs:

- https://docs.flutter.dev/deployment/android

---

## Notes for Beginners

- Providers in `lib/providers/` manage app state and business logic.
- Services in `lib/services/` wrap Firebase APIs.
- UI screens stay focused on form/display logic.
- CRUD for expenses is done through `ExpenseProvider` and persisted to Firestore.


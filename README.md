# Flutter Multi-Screen Application

## Student Information
- **Name:** Usman Ghani
- **Student ID:** SE-221043

---

## Project Overview

A complete multi-screen Flutter application featuring user authentication, form validation, and navigation, built with clean architecture principles.

---

## Features

### 1. Registration Screen
- First Name, Last Name, Email, Gender (dropdown), Password, Confirm Password
- Real-time field validation with error messages
- Password rules: min 6 characters, at least 1 uppercase letter, at least 1 special character
- Submit button disabled until all fields are valid
- On success: shows success message and navigates to Login

### 2. Login Screen
- Email and password fields with real-time validation
- Show/hide password toggle (eye icon)
- "Remember Me" checkbox with `shared_preferences` persistence
- Shows error message on invalid credentials
- Navigates to Dashboard on successful login

### 3. Dashboard Screen
- Displays logged-in user's name and gender badge
- Avatar placeholder with user's initial
- Scrollable list of 3 subjects:
  - Mobile App Development
  - Software Re-engineering
  - Management Information Systems (MIS)
- Tap a subject to navigate to Detail Screen
- Logout button with confirmation dialog

### 4. Detail Screen
- Subject name displayed prominently in the app bar
- Banner image area with subject-specific icon
- Course overview / description section
- Schedule details (days + class time)

---

## Architecture

```
lib/
├── main.dart                          # App entry point & theme
├── enums/
│   ├── gender_enum.dart               # Gender enum with display names
│   └── auth_state_enum.dart           # Authentication state enum
├── models/
│   ├── user_model.dart                # User data model
│   └── subject_model.dart             # Subject data model
├── validators/
│   └── app_validator.dart             # Reusable AppValidator class
├── controllers/
│   ├── auth_controller.dart           # Authentication business logic
│   ├── registration_controller.dart   # Registration form state & logic
│   └── dashboard_controller.dart      # Subject list data
└── screens/
    ├── registration_screen.dart       # Registration UI
    ├── login_screen.dart              # Login UI
    ├── dashboard_screen.dart          # Dashboard UI
    └── detail_screen.dart             # Subject detail UI
```

### Key Design Decisions
| Concern | Solution |
|---|---|
| Validation logic | `AppValidator` static class — UI never contains validation rules |
| Business logic | Controller classes hold state, form controllers, and logic |
| Enums | `Gender` and `AuthState` enums for type-safe categorical values |
| Remember Me | `shared_preferences` package persists email + password locally |
| Data passing | User model passed to Dashboard; Subject model passed to Detail |

---

## Getting Started

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0
- Android Studio / VS Code with Flutter extension

### Run the App

```bash
# Install dependencies
flutter pub get

# Run on connected device or emulator
flutter run
```

---

## Screenshots

| Login Screen | Registration Screen |
|---|---|
| *(screenshot)* | *(screenshot)* |

| Dashboard Screen | Detail Screen |
|---|---|
| *(screenshot)* | *(screenshot)* |

---

## Dependencies

| Package | Version | Purpose |
|---|---|---|
| `shared_preferences` | ^2.2.2 | Persist Remember Me credentials |
| `cupertino_icons` | ^1.0.6 | iOS-style icons |

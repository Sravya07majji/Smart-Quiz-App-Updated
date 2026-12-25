# Smart Quiz App

A Flutter-based interactive quiz application designed to make learning fun through category-based quizzes, user authentication, and performance tracking.

## About the Project

Smart Quiz App is an improved quiz application developed using Flutter and Dart. Users can create an account, sign in, explore different quiz categories, answer questions, and view their scores. The application also includes Firebase Authentication and additional features to improve the user experience.

## Features

- User Registration and Login
- Google Sign-In
- Forgot Password functionality
- User Profile Management
- Secure Logout
- Category-based quizzes
- Randomized questions
- Timer for each question
- Score calculation and result display
- Answer explanations
- High-score tracking
- Daily Challenge
- Leaderboard screen
- Simple and user-friendly interface

## Technologies Used

- Flutter
- Dart
- Firebase Authentication
- Cloud Firestore (if configured)
- Shared Preferences
- Google Sign-In
- Android Studio
- Visual Studio Code
- Git and GitHub

## Project Structure

```text
lib/
├── data/
│   ├── questions.dart
│   └── score_storage.dart
├── models/
│   └── question_model.dart
├── screens/
│   ├── home_screen.dart
│   ├── instructions_screen.dart
│   ├── quiz_screen.dart
│   ├── result_screen.dart
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── profile_screen.dart
│   ├── daily_challenge_screen.dart
│   └── leaderboard_screen.dart
├── services/
│   ├── auth_service.dart
│   └── daily_challenge_service.dart
├── widgets/
│   ├── category_card.dart
│   └── instruction_tile.dart
├── firebase_options.dart
└── main.dart
```

## App Screenshots

Add your application screenshots to the `screenshots/` folder and display them below.

### Home Screen

![Home Screen](screenshots/home_screen.png)

### Quiz Screen

![Quiz Screen](screenshots/Quiz_screen.png)

### Result Screen

![Result Screen](screenshots/Result_screen.png)

## How to Run the Project

1. Install Flutter SDK.
2. Clone this repository.
3. Open the project in Visual Studio Code.
4. Open the terminal and execute:

```bash
flutter pub get
flutter run
```

## Firebase Configuration

This application uses Firebase Authentication for user registration, login, Google Sign-In, and password reset functionality.

To run the project with your own Firebase setup:

1. Create a Firebase project.
2. Register your Android application.
3. Configure Firebase using FlutterFire CLI.
4. Enable the required authentication providers.

## GitHub Repository

[Smart Quiz App - Updated](https://github.com/Sravya07majji/Smart-Quiz-App-Updated)

## Developed By

**Sravya Majji**

**Project:** Smart Quiz App
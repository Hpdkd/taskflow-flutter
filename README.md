# ✅ TaskFlow — Kanban Task Manager

> A beautiful cross-platform task management app built with Flutter & Firebase. Drag tasks, set deadlines, sync in real time.

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.x-blue?logo=dart)
![Firebase](https://img.shields.io/badge/Firebase-Firestore-orange?logo=firebase)
![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20Android-lightgrey)
![License](https://img.shields.io/badge/License-MIT-green)

## 📱 Download & Try

📲 **[Download APK (Android)](https://github.com/hyppolitedakodo/taskflow/releases/latest)**

> Test credentials: `demo@taskflow.app` / `Demo1234`

## ✨ Features

- 🔐 **Firebase Authentication** — Email/password + Google Sign-In
- 🗂️ **Kanban board** — 3 columns: Todo / In Progress / Done
- ✏️ **Full task CRUD** — title, description, priority, due date
- 🔔 **Local notifications** for upcoming deadlines
- 🌙 **Dark mode / Light mode** toggle
- ☁️ **Real-time sync** via Firestore (changes appear instantly on all devices)
- 📱 **Works on iOS & Android** from a single codebase

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter 3.x |
| Language | Dart 3.x |
| State management | Riverpod 2.x |
| Backend | Firebase (Auth + Firestore + FCM) |
| Notifications | flutter_local_notifications |
| UI Components | flutter_slidable, intl |

## 🚀 Installation

### Prerequisites
- Flutter SDK 3.x
- Dart 3.x
- A Firebase project (free Spark plan works)

```bash
# Clone the repository
git clone https://github.com/hyppolitedakodo/taskflow.git
cd taskflow

# Install dependencies
flutter pub get
```

### Firebase Setup

1. Create a project at [console.firebase.google.com](https://console.firebase.google.com)
2. Enable **Authentication** (Email/Password + Google)
3. Enable **Firestore Database** (start in test mode)
4. Download `google-services.json` → paste into `android/app/`
5. Download `GoogleService-Info.plist` → paste into `ios/Runner/`

```bash
# Run on connected device or emulator
flutter run

# Build release APK
flutter build apk --release
```

## 📁 Project Structure

```
lib/
├── main.dart
├── firebase_options.dart
├── models/
│   └── task.dart
├── providers/
│   ├── auth_provider.dart
│   └── task_provider.dart
├── screens/
│   ├── login_screen.dart
│   ├── home_screen.dart       # Kanban board
│   ├── task_detail_screen.dart
│   └── settings_screen.dart
├── services/
│   ├── auth_service.dart
│   └── firestore_service.dart
└── widgets/
    ├── task_card.dart
    ├── kanban_column.dart
    └── theme_toggle.dart
```

## 🔥 Firestore Data Structure

```
users/{userId}/
  tasks/{taskId}/
    title: string
    description: string
    status: "todo" | "in_progress" | "done"
    priority: "low" | "medium" | "high"
    dueDate: timestamp
    createdAt: timestamp
```

## 🤝 Available for Freelance

Need a similar mobile app for your business?

- 💼 [Hire me on Upwork](https://www.upwork.com/freelancers/hyppolitedakodo)
- 🎯 [Order on Fiverr](https://www.fiverr.com/hyppolitedakodo)
- 📧 hyppolitedakodo@gmail.com

**Expertise:** Flutter, Dart, Firebase, REST APIs, iOS & Android

## 📄 License

MIT License — free to use and modify.

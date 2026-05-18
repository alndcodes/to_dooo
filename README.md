# ToDooo 📝

A clean and minimal task management app built with Flutter. ToDooo lets users create, track, and complete daily tasks with a personalized experience.

---

## 📱 Screenshots & Flow

```
Register Screen  →  Home Screen  →  Add Task Screen
```

---

## ✨ Features

- **Personalized Welcome** — Enter your name on launch; it's displayed throughout the app
- **Upcoming Tasks** — Horizontal scrollable card list showing all pending tasks
- **Complete Tasks** — Mark tasks as done; they move to a completed grid below
- **Undo Completion** — Move a completed task back to upcoming with one tap
- **Add New Tasks** — Create tasks with a name, date, time, and a custom image
- **Empty State Handling** — Friendly prompts when task lists are empty
- **Persistent Navigation Bar** — Quick access to Home and Add Task from any screen

---

## 🗂️ Project Structure

```
lib/
├── main.dart        # App entry point + Register screen
├── home.dart        # Main screen with upcoming & completed task lists
└── add_task.dart    # Form screen for creating new tasks

imgs/
├── eat.jpeg
├── read_book.jpeg
├── take_pill.jpeg
├── code.jpeg
└── other.png
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (v3.0+)
- Dart SDK (included with Flutter)
- Android Studio / Xcode (for emulator) or a physical device

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/todooo.git
   cd todooo
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Add image assets**

   Place the following images inside an `imgs/` folder at the project root:
   - `eat.jpeg`
   - `read_book.jpeg`
   - `take_pill.jpeg`
   - `code.jpeg`
   - `other.png`

   Then declare the assets in `pubspec.yaml`:
   ```yaml
   flutter:
     assets:
       - imgs/eat.jpeg
       - imgs/read_book.jpeg
       - imgs/take_pill.jpeg
       - imgs/code.jpeg
       - imgs/other.png
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

---

## 📦 Dependencies

| Package | Version | Purpose |
|---|---|---|
| [`google_fonts`](https://pub.dev/packages/google_fonts) | ^6.x | Montserrat font throughout the app |
| `flutter/cupertino` | built-in | iOS-style time picker on Add Task screen |

Add to `pubspec.yaml`:
```yaml
dependencies:
  flutter:
    sdk: flutter
  google_fonts: ^6.2.1
```

---

## 🧭 App Navigation

### 1. Register Screen (`main.dart`)
- User enters their name
- Validates that the name field is not empty (shows a red snackbar if empty)
- Navigates to the Home screen, passing the username

### 2. Home Screen (`home.dart`)
- **Upcoming Tasks** — Horizontal `ListView` of task cards, each showing:
  - Task image (circular)
  - Task name, date, and time
  - ✅ Check button to mark complete
- **Completed Tasks** — 2-column `SliverGrid` of finished tasks, each with:
  - ↩️ Redo button to move back to upcoming
- Bottom `NavigationBar` with Home and Add Task shortcuts

### 3. Add Task Screen (`add_task.dart`)
- Text field for task name
- `CalendarDatePicker` for selecting a date
- `CupertinoDatePicker` (time mode) for selecting a time
- Horizontal image picker (5 preset images with selection highlight)
- Tapping ➕ in the header saves the task and returns it to the Home screen

---

## 🎨 Color Palette

| Role | Color | Hex |
|---|---|---|
| Background | Cream White | `#F9F7F2` |
| Primary (AppBar, NavBar) | Dark Navy | `#152E3D` |
| Accent / Cards | Warm Gold | `#E6CA9A` |
| Complete Button | Soft Green | `#DBEB C0` |
| Undo Button | Terracotta Red | `#BD574A` |
| Selected Image Highlight | Light Green | `#AACD7C` |

---

## ⚠️ Known Issues & Potential Improvements

- **`late` variables in `add_task.dart`** — `selectedDate`, `selectedTime`, and `selectedImage` are declared as `late` without defaults. If the user taps ➕ without interacting with the pickers first, the app will throw a `LateInitializationError`. Consider initializing them to `DateTime.now()`, a default time string, and `images[0]` respectively in `initState`.

- **Image reuse across instances** — Flutter `Image` widgets are not easily shareable across widget rebuilds. Consider storing image asset paths (`String`) in the task map instead of `Image` widget instances, and building the `Image` widget at render time.

- **No data persistence** — Tasks are stored in memory only and are lost when the app is closed. Consider integrating `shared_preferences` or `sqflite` for local storage.

- **Missing asset path** — In `add_task.dart`, the last image is loaded as `Image.asset("other.png", ...)` instead of `Image.asset("imgs/other.png", ...)`, which will cause a runtime error.


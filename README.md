# 🌍 Country Explorer - Discover the World

A premium, feature-rich Flutter application for exploring information about countries around the globe. Built with **Clean Architecture** and **BLoC** for a scalable, robust, and maintainable codebase.

---

## ✨ Features

- 🔍 **Search Countries**: Find any country instantly with real-time search functionality.
- 📋 **Detailed Information**: View comprehensive data including population, area, region, sub-region, and timezones.
- ❤️ **Favorites System**: Save your favorite countries for quick offline access using local persistence.
- 🌓 **Dynamic Theme Support**: Seamlessly switch between **Light Mode**, **Dark Mode**, or sync with your **System Settings**.
- 📶 **Offline Support**: Favorites and previously loaded data are accessible even without an internet connection.
- 🎨 **Modern UI/UX**: Clean, intuitive interface with Material 3 design and smooth animations.

---

## 📸 Screenshots

| 🏠 Home (Light) | 🔍 Search (Dark) | 📊 Details (Light) |
| :---: | :---: | :---: |
| ![Home Light](screenshots/home_light.png) | ![Search Dark](screenshots/search_dark.png) | ![Details Light](screenshots/details_light.png) |

| ❤️ Favorites (Dark) | ⚙️ Settings (Light) | 🌓 System Theme |
| :---: | :---: | :---: |
| ![Favorites Dark](screenshots/favorites_dark.png) | ![Settings Light](screenshots/settings_light.png) | ![System Theme](screenshots/theme_mode.png) |

*(Note: Replace the images above with actual screenshots in the `screenshots/` directory)*

---

## 🛠 Tech Stack

- **Framework**: [Flutter](https://flutter.dev)
- **State Management**: [flutter_bloc](https://pub.dev/packages/flutter_bloc)
- **Dependency Injection**: [get_it](https://pub.dev/packages/get_it)
- **Networking**: [http](https://pub.dev/packages/http)
- **Local Database**: [sqflite](https://pub.dev/packages/sqflite) (for Favorites)
- **Persistence**: [shared_preferences](https://pub.dev/packages/shared_preferences) (for Theme settings)
- **Architecture**: Clean Architecture (Data, Domain, and Presentation Layers)

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (latest version recommended)
- Android Studio / VS Code with Flutter extension
- An emulator or physical device

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/country_explorer.git
   cd country_explorer
   ```

2. **Get dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

---

## 🏗 Project Structure

```text
lib/
├── core/               # Shared logic, theme, constants, and database
├── features/           # Feature-based modular structure
│   └── country_list/   # Main feature handling list, search, favorites, and details
│       ├── data/       # Repositories and data sources (API & DB)
│       ├── domain/     # Entities and use cases (Business logic)
│       └── presentation/# BLoC, UI Pages, and Widgets
└── injection_container.dart # Dependency injection setup
```

---

## 🤝 Contributing

Contributions are welcome! If you have suggestions for new features or improvements, feel free to open an issue or submit a pull request.

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

Developed with ❤️ by [Biruk](https://github.com/biruktadele)

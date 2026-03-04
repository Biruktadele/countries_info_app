# 🌍 ExploreWorld: The Ultimate Country Guide

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Clean Architecture](https://img.shields.io/badge/Architecture-Clean-green?style=for-the-badge)](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
[![BLoC](https://img.shields.io/badge/State--Management-BLoC-blue?style=for-the-badge)](https://pub.dev/packages/flutter_bloc)

**ExploreWorld** is a premium, high-performance Flutter application designed to provide a world-class experience for discovering global information. Built with a focus on **Clean Architecture** and **Modern UI**, it features high-speed search, offline persistence, and a beautiful dynamic theme engine.

---

## 🚀 Key Features

### 🌓 Night & Day Mode
- **Smart Switching**: Seamlessly toggle between Light and Dark modes.
- **System Sync**: Automatically matches your OS theme settings.
- **Persistent Choice**: Remembers your preferred mode even after the app closes.

### 🔍 Advanced Search
- **Real-Time Filtering**: Find any country instantly as you type.
- **Sorted Results**: Countries are automatically sorted alphabetically for easy discovery.

### ❤️ Personal Favorites
- **Offline Access**: Save countries to your favorites list for later viewing.
- **Local Storage**: Uses a high-performance SQLite database (`sqflite`) for lightning-fast data retrieval without internet.

### 📊 Deep Insights
- **Key Stats**: View Population, Area, Region, and Sub-region.
- **Global Context**: Explore unique timezones and regional details for every nation.

---

## 📸 App Showcase

| 🏠 Home Screen |  Country Details | ❤️ Favorites List |
| :---: | :---: | :---: |
| <img src="https://github.com/Biruktadele/countries_info_app/blob/main/images/Screenshot_20260304_120150.jpg?raw=true" width="200" alt="Home"> | <img src="https://github.com/Biruktadele/countries_info_app/blob/main/images/Screenshot_20260304_120204.jpg?raw=true" width="200" alt="Details"> | <img src="https://github.com/Biruktadele/countries_info_app/blob/main/images/Screenshot_20260304_120236.jpg?raw=true" width="200" alt="Favorites"> |

| ⚙️ App Settings | 🌓 Night Mode |
| :---: | :---: |
| <img src="https://github.com/Biruktadele/countries_info_app/blob/main/images/Screenshot_20260304_120334.jpg?raw=true" width="200" alt="Settings"> | <img src="https://github.com/Biruktadele/countries_info_app/blob/main/images/Screenshot_20260304_120356.jpg?raw=true" width="200" alt="Night Mode"> |

---

## 🛠 Built With

- **Core**: Flutter & Dart (SDK ^3.10.1)
- **Architecture**: Domain-Driven Design (DDD) & Clean Architecture
- **State Management**: `flutter_bloc` for predictable state changes.
- **Data Persistence**: 
  - `sqflite` (Relational Database for Favorites)
  - `shared_preferences` (Persistent App Settings)
- **Networking**: `http` for fetching real-time global data.
- **Dependency Injection**: `get_it` for decoupling components.

---

## 📂 Project Roadmap

```bash
lib/
├── core/               # Shared logic, Theme Cubit, & DB Helpers
├── features/           # Modular Feature Folders
│   └── country_list/   # Core Business Logic & UI
│       ├── data/       # API & Local Data Sources
│       ├── domain/     # Use Cases & Entities
│       └── presentation/# BLoCs, Pages, & Widgets
└── main.dart           # App Entry Point & Provider Setup
```

---

## ⚙️ Setup & Installation

1. **Clone the project**
   ```bash
   git clone https://github.com/your-username/explore-world.git
   ```
2. **Install Dependencies**
   ```bash
   flutter pub get
   ```
3. **Run the App**
   ```bash
   flutter run
   ```

---

## 🤝 Let's Connect!

Project developed with precision and care by **[Biruk](https://github.com/biruktadele)**. 

Feel free to open an issue or pull request if you want to contribute to the project!

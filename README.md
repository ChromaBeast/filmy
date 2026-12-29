# 🎬 Filmy

A beautiful movie discovery app built with Flutter. Browse trending movies, search your favorites, and find out where to watch them.

![Flutter](https://img.shields.io/badge/Flutter-3.10+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.10+-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-MIT-green)

## ✨ Features

- 🔥 **Trending Movies** - Browse what's popular right now
- 🎯 **Top Rated** - Discover critically acclaimed films
- 🎭 **Now Playing** - See what's currently in theaters
- 📅 **Upcoming** - Get hyped for future releases
- 🔍 **Smart Search** - Find movies with debounced search
- 📺 **Watch Providers** - See where to stream, rent, or buy
- 🎨 **Beautiful UI** - Modern design with smooth animations

## 📱 Screenshots

| Home | Movie Details | Search |
|------|---------------|--------|
| Trending, Top Rated, Now Playing, Upcoming sections | Full movie info with backdrop, rating, overview | Real-time search results |

## 🏗️ Architecture

```
lib/
├── core/           # App configuration & DI
│   └── di/         # GetIt service locator
├── data/           # Data layer
│   ├── models/     # Movie & WatchProvider models
│   ├── repositories/   # Movie repository
│   └── services/   # TMDB API service
├── presentation/   # UI layer
│   ├── blocs/      # BLoC state management
│   ├── screens/    # Home & Detail screens
│   └── widgets/    # Reusable components
└── router/         # GoRouter navigation
```

## 🛠️ Tech Stack

| Category | Technology |
|----------|------------|
| **Framework** | Flutter 3.10+ |
| **State Management** | flutter_bloc |
| **Dependency Injection** | get_it |
| **Navigation** | go_router |
| **Networking** | http |
| **Image Caching** | cached_network_image |

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.10+
- TMDB API Key ([Get one here](https://www.themoviedb.org/settings/api))

### Installation

1. Clone the repository
   ```bash
   git clone https://github.com/ChromaBeast/filmy.git
   cd filmy
   ```

2. Install dependencies
   ```bash
   flutter pub get
   ```

3. Run the app with your TMDB API key
   ```bash
   flutter run --dart-define=TMDB_API_KEY=your_key
   ```

   Pass the same flag to `flutter build`.

## 📦 Download

Get the latest release APK from the [Releases](https://github.com/ChromaBeast/filmy/releases) page.

## 🤝 Contributing

Contributions are welcome! Feel free to open issues or submit pull requests.

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

<p align="center">Made with ❤️ and Flutter</p>

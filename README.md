# Islami App (`quran_app_abbas`)

A full-featured Islamic companion mobile application built with **Flutter**, **Clean Architecture**, **Bloc / Cubit**, **Dependency Injection (`get_it` + `injectable`)**, background audio streaming, local prayer notifications, and an iOS 27-style **Liquid Glass** navigation bar.

---

## Features

- **Animated Splash & Onboarding**
  - Custom animated splash screen and first-launch onboarding flow persisted locally.
- **Quran**
  - Browse and search all **114 Suras** by Arabic or English name with scroll-based pagination.
  - **Most Recent Suras** horizontal history persisted via `SharedPreferences`.
  - **Sura Details:** Book-like **RTL `PageView`** with continuous right-aligned verses, Basmala on page 1 (except Suras 1 & 9), dark Islamic geometric background, frosted double-border Mushaf card, verse-count badge, pill page indicator, and **`A-` / `A+` font-size controls**.
- **Hadith**
  - Interactive carousel of **50 Hadiths** (`carousel_slider`).
  - **Hadith Details:** Frosted Mushaf reading card over a dark arabesque background with right-aligned RTL text and **`A-` / `A+` font-size controls**.
- **Sebha (Digital Tasbeeh)**
  - Animated rotating beads (`1 / 30` turn per tap) with unlimited counting.
  - Per-praise **Reset** button.
  - **Add & Delete custom praises** persisted in `SharedPreferences`.
- **Radio & Reciters**
  - Stream live Quran radio channels or listen to Sura recitations from multiple reciters (`mp3quran.net` API).
  - **Background audio playback** with lock-screen & notification controls (`audio_service` + `audioplayers`).
  - Interactive **seek bar + elapsed/remaining time** for finite tracks and **mute/unmute** toggle.
  - **Global floating `MiniAudioPlayerBar`** visible across all tabs, detail screens, and non-active Radio sub-views — tap to jump straight back to the playing station or reciter (pre-filling the reciter search field to highlight the active reciter), with notification center playback tracker synced across track switches.
  - **Lazy loading & caching:** Radio channels load lazily on first tab visit, reciters are cached per Sura in memory, and both lists paginate on scroll.
- **Prayer Times & Azkar**
  - Location-based daily prayer times (`geolocator`) with a live countdown to the next prayer.
  - **Scheduled local prayer notifications** (`flutter_local_notifications` + `timezone`) with vibration and a persisted mute toggle.
  - Categorized **Azkar** (Morning, Evening, Waking, Sleeping, After Prayers, Quranic Prayers, Prophets' Azkar, and Tasabeeh).

---

## Architecture & Engineering

### Clean Architecture (Feature-First)
Each feature is organized into three layers:
- `domain/` — Pure Dart `Equatable` entities, repository interfaces (`abstract interface class`), and use cases (`UseCase<T, Params>` / `SyncUseCase<T, Params>`).
- `data/` — Local/remote data sources, API response models, and repository implementations (`*RepositoryImpl`).
- `presentation/` — `Cubit` + `State` classes, pages, and reusable widgets.
- Core `Result<T>` (`Success` / `Error`) sealed class and typed `Failure` subclasses for consistent error handling.

### State Management & Dependency Injection
- **State Management:** `flutter_bloc` (`Cubit`) + `Equatable`.
- **Dependency Injection:** `get_it` + `injectable` (`lib/core/di/injection.dart`) with async pre-resolved dependencies (`SharedPreferences`, `http.Client`, `FlutterLocalNotificationsPlugin`, `IslamiAudioHandler`).

### Caching, Persistence & Lazy Loading
- **Local Persistence (`SharedPreferences`):** Onboarding status, Most Recent Suras, custom Sebha praises, and prayer notification mute preference.
- **In-Memory Caching:** Per-Sura reciter lists cached in `RadioCubit`.
- **Lazy Loading & Pagination:** Deferred network fetching for Radio channels and scroll-based pagination for Suras, Radios, and Reciters.

### UI & Responsiveness
- **Liquid Glass Bottom Bar:** Floating transparent `LiquidGlassBottomBar` powered by `liquid_glass_renderer` (`1.0.0-dev.3`) with Flutter GPU enabled (`EnableFlutterGPU` in `AndroidManifest.xml` and `FLTEnableFlutterGPU` in `Info.plist`) and automatic `FakeGlass` fallback.
- **Responsive Sizing:** `flutter_screenutil_plus` across all layouts.

---

## Tech Stack

| Category | Packages |
| --- | --- |
| State Management | `flutter_bloc`, `equatable` |
| Dependency Injection | `get_it`, `injectable`, `injectable_generator`, `build_runner` |
| Audio & Notifications | `audioplayers`, `audio_service`, `flutter_local_notifications`, `timezone` |
| Networking & Location | `http`, `geolocator` |
| Storage | `shared_preferences` |
| UI & Effects | `liquid_glass_renderer`, `flutter_screenutil_plus`, `carousel_slider`, `smooth_page_indicator` |

---

## Project Structure

```text
lib/
├── config/theme/               # Light & dark ThemeData
├── core/
│   ├── di/                     # get_it + injectable setup & register module
│   ├── error/                  # Exceptions & Failure types
│   ├── extensions/             # Context helpers
│   ├── prefs_manager/          # SharedPreferences wrapper
│   ├── services/               # API response models & services
│   ├── sources/                # AssetsManager, ColorsManager, RoutesManager
│   ├── usecases/               # Base UseCase & Result<T>
│   ├── utils/                  # Dialog utilities
│   └── widgets/                # Shared UI components (DetailsReadingScaffold, MushafReadingCard)
└── features/
    ├── splash_animation/       # Animated splash screen
    ├── onboarding_screen/      # First-launch onboarding
    ├── sura_details/           # Paginated RTL Quran reader
    └── main_layout/            # Shell + LiquidGlassBottomBar
        └── presentation/
            └── pages/
                └── tabs/
                    ├── quran/  # Suras list, search, most recent
                    ├── hadith/ # Hadith carousel & details
                    ├── sebha/  # Unlimited Tasbeeh counter & custom praises
                    ├── radio/  # Live radio, reciters, background audio & mini player
                    └── time/   # Prayer times, notifications & Azkar
```

---

## Getting Started

### Prerequisites
- Flutter SDK (Dart `^3.8.1`)
- Android Studio / Xcode for device builds

### Setup & Run
1. **Clone the repository**
   ```bash
   git clone https://github.com/xRawash/Islami-App-C20-Appas.git
   cd Islami-App-C20-Appas
   ```
2. **Install dependencies**
   ```bash
   flutter pub get
   ```
3. **Regenerate DI configuration (if modifying `@injectable` classes)**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
4. **Run the app**
   ```bash
   flutter run
   ```

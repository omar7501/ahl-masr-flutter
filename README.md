# Ahl Masr Restaurant — Flutter Game

A complete 2D cooking game built with **Flutter** (Dart). No third-party
packages — only the Flutter SDK.

## Features

- Tap the ingredients in the order shown on the order card
- **55 Egyptian recipes** across breakfast, popular dishes, grills, tagines,
  desserts and drinks — each with its own step sequence (imported from the
  original Ahl Masr recipe data)
- Recipes carry Arabic and English names (e.g. Fava Beans with Country Ghee,
  Hot Sesame Falafel Platter, Koshari, Hawawshi, Feteer...)
- Live order timer, three lives, coin rewards and round bonuses
- Three upgrades: faster grill (+2s per order), extra heart, bigger tips (+20%)
- Level progression with increasing order targets
- Full Arabic (RTL) and English (LTR) support with a one-tap language switch
- Responsive layout that runs on Android, iOS and the web

## Project structure

```
lib/main.dart          Game state, screens and localisation
lib/recipes.dart       55 Egyptian recipes (id, AR/EN name, emoji steps, price, level)
android/               Android runner
web/                   Web runner
test/widget_test.dart  Smoke test
```

## Run

```bash
flutter pub get
flutter run              # connected device or emulator
flutter run -d chrome    # web
```

## Build

```bash
flutter build apk --release        # Android APK
flutter build appbundle            # Play Store bundle
flutter build web --release        # Web (output: build/web)
```

## Customise

- **Recipes** — edit the `kRecipes` list in `lib/main.dart`
- **Ingredients** — edit the `kIngredients` map (emoji + key)
- **Upgrades** — `GameState.priceOf`, `atMax` and `buy`
- **Texts** — the `L10n` class holds every English and Arabic string
- **Colours** — `ThemeData` in `AhlMasrApp`

## Requirements

- Flutter 3.50 or newer (Dart 3.14+)
- No external packages, no backend, no network calls

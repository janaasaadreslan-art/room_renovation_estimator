# Renovate: Room Renovation Estimator

A Flutter app that estimates how much paint, floor tiles and wallpaper a room needs and what it will cost. Enter the room size, pick your materials, and the Summary tab shows the amounts, a cost breakdown and the grand total.

## Team

CSCI410 Mobile Application Development · Lebanese International University (LIU) · Fall 2026

| Member | Role | Main parts |
|---|---|---|
| **Jana Reslan** | UI lead | App and theme (`main.dart`), tabs and top bar (`home_page.dart`), Room and Paint tabs, `RoomData` model, reusable `MyTextField` and `MyButton`, design and dark mode |
| **Nour Al Saify** | Logic lead | Calculations (`estimator.dart`), Floor tab, Summary tab, `ResultCard` |

## Screenshots

| Room | Paint | Floor |
|:---:|:---:|:---:|
| <img src="screenshots/room.jpg" width="230" alt="Room tab with length, width, height, doors and windows"> | <img src="screenshots/paint.jpg" width="230" alt="Paint tab with coverage, price, coats and wall color"> | <img src="screenshots/floor.jpg" width="230" alt="Floor tab with tile size, tile price, waste and wallpaper rolls"> |

| Summary | Summary (dark mode) |
|:---:|:---:|
| <img src="screenshots/summary.jpg" width="230" alt="Summary tab with cost cards, cost bar and grand total"> | <img src="screenshots/summary_dark.jpg" width="230" alt="Summary tab in dark mode"> |

## Features

- **Four tabs:** Room → Paint → Floor → Summary, with a button on each tab that moves you to the next one.
- **Room:** length, width and height in meters, plus doors and windows with − / + buttons.
- **Paint:** coverage (m² per liter), price per liter, 1 to 3 coats, and a wall color picker with 8 common house colors (White, Off-White, Cream, Beige, Greige, Light Grey, Sage, Pale Blue).
- **Floor:** tile size (30, 45 or 60 cm), price per tile and an optional 10% waste allowance.
- **Wallpaper:** roll size (0.53, 0.70 or 1.06 × 10 m) and price per roll.
- **Summary:** a card for each material with its amount and cost, a color bar showing each material's share of the total, and the grand total.
- **Input checks:** only numbers greater than 0 are accepted. Anything else shows a message instead of a wrong result.
- **Dark mode:** switch with the sun/moon button in the top bar.
- **Reset:** clears everything back to the defaults and returns to the Room tab.

## How the estimate is calculated

All the math lives in [`lib/logic/estimator.dart`](lib/logic/estimator.dart).

| What | Formula |
|---|---|
| Wall area | 2 × (length + width) × height − doors × 1.9 m² − windows × 1.5 m² |
| Paint | wall area × coats ÷ coverage, rounded up to whole liters |
| Floor area | length × width |
| Tiles | floor area ÷ tile area × (1 + waste %), rounded up |
| Wallpaper | wall area ÷ roll area, rounded up, + 1 spare roll |
| Total | paint cost + tile cost + wallpaper cost |

With the default room (5 × 4 × 3 m, 1 door, 2 windows), the app estimates 10 L of paint, 62 tiles and 11 rolls of wallpaper, for **$460.00** in total.

## Getting started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart 3.13 or newer).

```bash
git clone https://github.com/janaasaadreslan-art/room_renovation_estimator.git
cd room_renovation_estimator
flutter pub get
flutter run
```

## Running the tests

```bash
flutter test
```

The tests in [`test/widget_test.dart`](test/widget_test.dart) check the estimator with the default room: wall area, liters, tiles, rolls and the $460 total.

## Project structure

```
lib/
├── main.dart              # App entry, light and dark themes
├── logic/
│   └── estimator.dart     # All the calculations
├── models/
│   ├── room_data.dart     # Everything the user enters, with defaults
│   └── paint_colors.dart  # The wall colors you can pick
├── screens/
│   └── home_page.dart     # Top bar, tabs and dark mode button
└── widgets/
    ├── room_tab.dart
    ├── paint_tab.dart
    ├── floor_tab.dart
    ├── summary_tab.dart
    ├── result_card.dart   # One material row in the Summary
    ├── my_button.dart
    └── my_text_field.dart
```

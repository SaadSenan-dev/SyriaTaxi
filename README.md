# Syria Car — Flutter Taxi Booking App

A clean, feature-complete mobile taxi booking application built with Flutter. Syria Car provides users with a map-based home screen, ride ordering, order history, wallet management, and full profile/settings management — all within a consistent green-themed UI.

---

## Features

- **Live Map View** — Detects user location via IP geolocation and renders an interactive OpenStreetMap using `flutter_map`, with a smooth fade-in animation and graceful fallback/retry state.
- **Order Now Flow** — Users can enter a pick-up address, select a destination, choose a ride type (Economy, Comfort, Van, Electric), and confirm a booking.
- **Order History** — Displays past and active rides with driver name, route, timestamp, and color-coded status badges (On The Way / Completed / Cancelled).
- **My Orders** — Dedicated orders page mirroring the ride card layout for quick order lookup.
- **Wallet** — Shows current balance, supports Add Money and Withdraw actions, and lists recent transactions.
- **Profile** — Editable user profile with photo upload placeholder, phone, name, and email fields.
- **Settings** — Profile summary card with quick-edit, and tiles for Dark Mode, Notifications, Language, Privacy, Help Center, and Logout.
- **About** — App information page with version, description, and a feature highlights list.
- **Sidebar Navigation** — Drawer with user avatar, name, email, and links to all major pages.
- **Splash Screen** — Branded loading screen with a 2-second delay before navigating to the home screen.
- **Custom App Bar** — Floating green app bar with hamburger menu, app title, and a notification icon.
- **Custom Bottom Bar** — Persistent bottom action bar with Order Now shortcut and History quick-access button.

---

## Screenshots

| Home (Map) | Order Now | History |
|---|---|---|
| _placeholder_ | _placeholder_ | _placeholder_ |

| Wallet | Settings | Sidebar |
|---|---|---|
| _placeholder_ | _placeholder_ | _placeholder_ |

> Replace placeholders with actual device screenshots.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter (Dart) |
| Map Rendering | [`flutter_map`](https://pub.dev/packages/flutter_map) |
| Map Tiles | OpenStreetMap |
| Geolocation | IP-based via [`ipapi.co`](https://ipapi.co) + [`http`](https://pub.dev/packages/http) |
| Coordinates | [`latlong2`](https://pub.dev/packages/latlong2) |
| Navigation | Flutter Named Routes |
| Font | Faculty (custom) |
| State | `StatefulWidget` + `setState` |

---

## Project Structure

```
lib/
├── app.dart                   # App entry point, route definitions, theme
├── main.dart                  # runApp()
│
├── screen/
│   ├── home/
│   │   └── home_screen.dart   # Main scaffold: AppBar + Map + BottomBar + Drawer
│   ├── map/
│   │   └── map.dart           # MapScreen: IP geolocation + flutter_map rendering
│   └── splash/
│       └── splashscreen.dart  # Branded splash with timed navigation
│
├── pages/
│   ├── about/
│   │   └── about_page.dart
│   ├── history/
│   │   └── history_page.dart
│   ├── order/
│   │   ├── order_now_page.dart
│   │   └── orders_page.dart
│   ├── profile/
│   │   └── profile_page.dart
│   ├── settings/
│   │   └── setting_page.dart
│   └── wallet/
│       └── wallet_page.dart
│
└── widgets/
    ├── appbar/
    │   └── app_bar.dart       # CustomAppBar
    ├── bottombar/
    │   └── bottom_bar.dart    # BottomBar with Order Now + History
    └── sidebar/
        └── side_bar.dart      # Drawer navigation
```

---

## Installation

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) `>=3.0.0`
- Dart `>=3.0.0`
- Android Studio / Xcode (for emulator or physical device)

### Steps

1. **Clone the repository**

   ```bash
   git clone https://github.com/your-username/syria-car.git
   cd syria-car
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Add the custom font**

   Place the `Faculty` font file(s) in `assets/fonts/` and ensure `pubspec.yaml` includes:

   ```yaml
   flutter:
     fonts:
       - family: Faculty
         fonts:
           - asset: assets/fonts/Faculty-Regular.ttf
   ```

4. **Verify `pubspec.yaml` dependencies**

   ```yaml
   dependencies:
     flutter:
       sdk: flutter
     flutter_map: ^6.x.x
     latlong2: ^0.9.x
     http: ^1.x.x
   ```

---

## Running the Project

```bash
# Run on connected device or emulator
flutter run

# Build release APK
flutter build apk --release

# Build for iOS (macOS only)
flutter build ios --release
```

> The app requires an active internet connection for map tile loading and IP-based geolocation.

---

## UI/UX Notes

- **Design language** — Consistent use of `Colors.green[300]` as the primary brand color across the app bar, bottom bar, sidebar header, and action buttons.
- **Card-based layout** — All content sections use white rounded cards (`BorderRadius.circular(20–28)`) with subtle `Colors.black12` shadows for depth.
- **Custom AppBar** — Implemented as a floating `Container` (not a native `AppBar`) to allow full border radius and shadow control.
- **Map fade-in** — `AnimatedOpacity` prevents a flash of empty content while map tiles load.
- **Status badges** — Color-coded ride status chips (orange / red / green) with `withOpacity(0.2)` tinted backgrounds for a pill-badge effect.
- **Responsive inputs** — `TextField` widths are constrained to `350px` for readability; `focusedBorder` uses green to reinforce brand color on interaction.

---

## Future Improvements

- **Authentication** — Login / registration flow with phone number OTP verification.
- **Real geolocation** — Replace IP-based detection with `geolocator` for GPS accuracy.
- **State management** — Migrate to Riverpod or BLoC for scalable state handling across pages.
- **Driver matching** — Real-time driver assignment with live location tracking on the map.
- **Dark mode** — Implement a `ThemeMode` toggle wired to the Settings page switch.
- **Localization** — Arabic/English language support using Flutter's `intl` package and RTL layout handling.
- **Backend integration** — Connect wallet, orders, and profile to a REST or Firebase backend.
- **Push notifications** — Ride status updates via Firebase Cloud Messaging.

---

## License

This project is licensed under the [MIT License](LICENSE).

```
MIT License

Copyright (c) 2025 Saad Sinan

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
```

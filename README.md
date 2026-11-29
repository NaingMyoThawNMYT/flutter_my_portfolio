# Naing Myo Thaw — Minimalist Flutter Portfolio (Android, iOS & Web)

A single-page, minimalist **black-and-white** Material 3 portfolio built with **Flutter 3.50.0** (Dart 3.14) — no tabs, no bottom bar, all information cleanly organized on one responsive page.

## Highlights
- **Pure 2-Color Palette (Black & White)** with Light (white bg / black ink) and Dark (black bg / white ink) toggle
- **Single-Page Minimalist Layout** — responsive for Android, iOS, and Web
- **Automatic App Store & Play Store App Logos** via [`AppLogo`](lib/widgets/app_logo.dart):
  - Fetches official App Store icons at runtime via Apple's iTunes Lookup API (`1Cube`, `QBayar`, `TPay Pro`)
  - Supports local asset overrides in `assets/images/apps/` (`1cube.png`, `qbayar.png`, `tpay_pro.png`, `flutter_money_manager.png`, `myfren.png`)
  - Falls back cleanly to monochrome Material icons when no store logo exists (e.g., `School Canteen mPOS`)

## Customization
- **Profile photo**: Add `assets/images/profile.jpg` (falls back to `NMT` monogram automatically).
- **App logos (optional offline/Play Store override)**: Drop PNG logos into `assets/images/apps/`.
- **Social links**: Update `socialLinks` in [`lib/data/portfolio_data.dart`](lib/data/portfolio_data.dart).

## Run Locally
```bash
flutter pub get
flutter run -d chrome   # Web
flutter run -d android  # Android
flutter run -d ios      # iOS
flutter test
```

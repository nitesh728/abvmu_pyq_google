# ABVMU MBBS PYQ

Offline-first Android application for MBBS students studying under **Atal Bihari Vajpayee Medical University (ABVMU), Uttar Pradesh**.

## Features
- Material 3 Dark Mode (default) and Light Mode with persistent local storage.
- All 4 academic years and exact 14 MBBS subjects.
- Offline-ready PDF asset mapping with `Coming Soon!` dialog for unavailable papers.
- Adaptive anchored Google AdMob banner configured with official test IDs.
- No login, no online database, no search bar, no unnecessary permissions.

## Open & Compile in Android Studio
1. Extract `abvmu_mbbs_pyq_flutter.zip`.
2. Open the `abvmu_mbbs_pyq` folder in Android Studio (Flutter plugin installed).
3. In the Android Studio terminal, run:
   ```bash
   flutter pub get
   ```
   *(This automatically generates `android/local.properties` and the Gradle wrapper scripts.)*
4. Connect an Android device or emulator and click **Run**, or build release artifacts:
   ```bash
   flutter build apk --release
   flutter build appbundle --release
   ```

## Adaptive Anchored Banner Ad (google_mobile_ads)
- Uses `AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(width)` inside `lib/widgets/banner_ad_widget.dart`.
- Anchored cleanly below `NavigationBar` separated by a hairline `Divider`.
- Collapses completely to `SizedBox.shrink()` when offline or if loading fails.
- Never shown inside dialogs or over `PdfViewerScreen`.

## Before Publishing to Play Store
1. Replace the official test AdMob App ID in `android/app/src/main/AndroidManifest.xml`.
2. Replace the official test banner Ad Unit ID in `lib/utils/app_constants.dart` (or pass `--dart-define=ADMOB_BANNER_UNIT_ID=ca-app-pub-xxx/yyy`).
3. Copy `android/key.properties.example` to `android/key.properties` with your upload keystore credentials.

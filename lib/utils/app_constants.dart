class AppConstants {
  AppConstants._();

  static const String appName = 'ABVMU MBBS PYQ';
  static const String appSubtitle = 'Previous Year Question Papers';
  static const String profileSubtitle =
      'Previous Year Question Papers for MBBS Students';
  static const String appVersion = '1.0.0';
  static const String developerName = 'Nitesh Kurmi';

  // External policy URLs
  static const String privacyPolicyUrl =
      'https://nitesh728.github.io/mywebsite/privacy-policy.html';
  static const String termsAndConditionsUrl =
      'https://nitesh728.github.io/mywebsite/terms-and-conditions.html';

  // Local preferences key
  static const String themePrefKey = 'abvmu_mbbs_pyq_theme_mode';

  // Google AdMob Configuration
  // Official Google TEST adaptive banner Ad Unit ID for development.
  // Override in release builds using:
  //   --dart-define=ADMOB_BANNER_UNIT_ID=ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY
  static const String _testBannerAdUnitId =
      'ca-app-pub-3940256099942544/9214589741';

  static const String bannerAdUnitId = String.fromEnvironment(
    'ADMOB_BANNER_UNIT_ID',
    defaultValue: _testBannerAdUnitId,
  );

  // Coming Soon dialog strings
  static const String comingSoonTitle = 'Coming Soon!';
  static const String comingSoonMessage =
      'This question paper will be available soon. Stay tuned for updates.';
}

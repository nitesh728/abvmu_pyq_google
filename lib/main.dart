import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app.dart';
import 'services/ad_service.dart';
import 'theme/theme_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait orientation for clean medical education layout
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  final themeProvider = ThemeProvider();
  await themeProvider.loadSavedTheme();

  // Initialize AdMob SDK asynchronously without blocking offline startup
  AdService.initialize();

  runApp(AbvmuMbbsPyqApp(themeProvider: themeProvider));
}

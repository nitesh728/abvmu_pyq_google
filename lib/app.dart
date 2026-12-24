import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/pyq_screen.dart';
import 'theme/app_theme.dart';
import 'theme/theme_provider.dart';
import 'utils/app_constants.dart';
import 'widgets/banner_ad_widget.dart';

class AbvmuMbbsPyqApp extends StatefulWidget {
  const AbvmuMbbsPyqApp({super.key, required this.themeProvider});

  final ThemeProvider themeProvider;

  @override
  State<AbvmuMbbsPyqApp> createState() => _AbvmuMbbsPyqAppState();
}

class _AbvmuMbbsPyqAppState extends State<AbvmuMbbsPyqApp> {
  @override
  void initState() {
    super.initState();
    widget.themeProvider.addListener(_onThemeChanged);
  }

  @override
  void dispose() {
    widget.themeProvider.removeListener(_onThemeChanged);
    super.dispose();
  }

  void _onThemeChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      themeMode: widget.themeProvider.themeMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: AppShell(themeProvider: widget.themeProvider),
      builder: (context, child) {
        return Column(
          children: [
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeBottom: true,
                child: child ?? const SizedBox.shrink(),
              ),
            ),
            const Material(
              color: Colors.transparent,
              child: SafeArea(
                top: false,
                child: BannerAdWidget(),
              ),
            ),
          ],
        );
      },
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.themeProvider});

  final ThemeProvider themeProvider;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  void _switchTab(int index) {
    if (_selectedIndex == index) return;
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PopScope(
      canPop: _selectedIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _selectedIndex != 0) {
          setState(() => _selectedIndex = 0);
        }
      },
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDark
                  ? [AppColors.darkBgTop, AppColors.darkBgBottom]
                  : [AppColors.lightBgTop, AppColors.lightBgBottom],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: IndexedStack(
              index: _selectedIndex,
              children: [
                HomeScreen(onOpenProfile: () => _switchTab(2)),
                PyqScreen(onGoHome: () => _switchTab(0)),
                ProfileScreen(themeProvider: widget.themeProvider),
              ],
            ),
          ),
        ),
        bottomNavigationBar: NavigationBar(
          height: 62,
          selectedIndex: _selectedIndex,
          backgroundColor: isDark ? AppColors.darkNavBg : Colors.white,
          indicatorColor: isDark
              ? AppColors.purple.withAlpha(72)
              : const Color(0xFFE0E7FF),
          onDestinationSelected: _switchTab,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book_rounded),
              label: 'PYQ',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
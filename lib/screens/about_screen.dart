import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../utils/app_constants.dart';
import '../widgets/banner_ad_widget.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _openUrl(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bodyColor = isDark ? Colors.white70 : const Color(0xFF475569);

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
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
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 8),
            const Center(
              child: CircleAvatar(
                radius: 36,
                backgroundColor: Color(0xFF1D4ED8),
                child: Icon(
                  Icons.local_hospital_rounded,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              AppConstants.appName,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              'Version ${AppConstants.appVersion}',
              textAlign: TextAlign.center,
              style: TextStyle(color: bodyColor),
            ),
            const SizedBox(height: 20),
            Text(
              'ABVMU MBBS PYQ is a student-friendly application designed to help '
              'MBBS students access previous-year university examination question '
              'papers in an organized and convenient manner.\n\n'
              'The application provides subject-wise and year-wise navigation '
              'for all four MBBS academic years.\n\n'
              'More question papers will be added in future updates.',
              style: TextStyle(fontSize: 14.5, height: 1.55, color: bodyColor),
            ),
            const Divider(height: 36),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(child: Icon(Icons.person_rounded)),
              title: Text('Developer'),
              subtitle: Text(AppConstants.developerName),
            ),
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: [
                  ListTile(
                    title: const Text('Privacy Policy'),
                    trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                    onTap: () => _openUrl(AppConstants.privacyPolicyUrl),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    title: const Text('Terms and Conditions'),
                    trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                    onTap: () => _openUrl(AppConstants.termsAndConditionsUrl),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const SafeArea(
        top: false,
        child: BannerAdWidget(),
      ),
    );
  }
}

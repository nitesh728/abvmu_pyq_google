import 'package:flutter/material.dart';
import '../data/subject_data.dart';
import '../models/subject_model.dart';
import '../theme/app_theme.dart';
import '../widgets/banner_ad_widget.dart';
import '../widgets/subject_card.dart';
import 'subject_papers_screen.dart';

class SubjectScreen extends StatelessWidget {
  const SubjectScreen({super.key, required this.year});

  final AcademicYearModel year;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subjects = SubjectData.getSubjectsForYear(year.id);
    final style = AppTheme.accentStyle(year.accent, isDark);

    return Scaffold(
      appBar: AppBar(title: Text(year.title)),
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
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: LinearGradient(colors: style.gradientColors),
                border: Border.all(color: style.borderColor, width: 1.4),
              ),
              child: Row(
                children: [
                  Icon(year.icon, size: 46, color: style.iconColor),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          year.shortTitle,
                          textAlign: TextAlign.right,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        Text('${subjects.length} Subjects'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (year.useGridForSubjects)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.05,
                ),
                itemCount: subjects.length,
                itemBuilder: (context, index) {
                  final subject = subjects[index];
                  return SubjectCard(
                    subject: subject,
                    isGridTile: true,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => SubjectPapersScreen(
                          subject: subject,
                          year: year,
                        ),
                      ),
                    ),
                  );
                },
              )
            else
              for (final subject in subjects) ...[
                SubjectCard(
                  subject: subject,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => SubjectPapersScreen(
                        subject: subject,
                        year: year,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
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

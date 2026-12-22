import 'package:flutter/material.dart';
import '../data/paper_data.dart';
import '../models/subject_model.dart';
import '../services/pdf_service.dart';
import '../theme/app_theme.dart';
import '../widgets/banner_ad_widget.dart';
import '../widgets/paper_card.dart';

class SubjectPapersScreen extends StatelessWidget {
  const SubjectPapersScreen({
    super.key,
    required this.subject,
    required this.year,
  });

  final SubjectModel subject;
  final AcademicYearModel year;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final papers = PaperData.getPapersForSubject(subject.id);
    final style = AppTheme.accentStyle(subject.accent, isDark);

    return Scaffold(
      appBar: AppBar(title: Text(subject.name)),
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
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: LinearGradient(colors: style.gradientColors),
                border: Border.all(color: style.borderColor, width: 1.4),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          subject.name,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        Text('${year.title} · ${papers.length} Papers'),
                      ],
                    ),
                  ),
                  Icon(subject.icon, size: 40, color: style.iconColor),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Available Question Papers',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: isDark ? Colors.white70 : const Color(0xFF475569),
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 12),
            for (final paper in papers) ...[
              PaperCard(
                paper: paper,
                onTap: () => PdfService.openPaper(
                  context: context,
                  paper: paper,
                  subjectName: subject.name,
                ),
              ),
              const SizedBox(height: 10),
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

import 'package:flutter/material.dart';
import '../models/subject_model.dart';
import '../theme/app_theme.dart';

class YearCard extends StatelessWidget {
  const YearCard({
    super.key,
    required this.year,
    required this.subjectCount,
    required this.onTap,
    this.horizontal = false,
  });

  final AcademicYearModel year;
  final int subjectCount;
  final VoidCallback onTap;
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final style = AppTheme.accentStyle(year.accent, isDark);
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final subColor = isDark ? Colors.white70 : const Color(0xFF475569);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          padding: horizontal
              ? const EdgeInsets.symmetric(horizontal: 18, vertical: 18)
              : const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: style.gradientColors,
            ),
            border: Border.all(color: style.borderColor, width: 1.4),
          ),
          child: horizontal
              ? Row(
                  children: [
                    Icon(Icons.school_rounded, size: 30, color: style.iconColor),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            year.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '($subjectCount Subjects)',
                            style: TextStyle(fontSize: 13, color: subColor),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded, color: subColor),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(year.icon, size: 38, color: style.iconColor),
                    const SizedBox(height: 12),
                    Text(
                      year.shortTitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '$subjectCount Subjects',
                      style: TextStyle(fontSize: 12, color: subColor),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/subject_model.dart';
import '../theme/app_theme.dart';

class SubjectCard extends StatelessWidget {
  const SubjectCard({
    super.key,
    required this.subject,
    required this.onTap,
    this.isGridTile = false,
  });

  final SubjectModel subject;
  final VoidCallback onTap;
  final bool isGridTile;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final style = AppTheme.accentStyle(subject.accent, isDark);
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          padding: isGridTile
              ? const EdgeInsets.symmetric(horizontal: 12, vertical: 18)
              : const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: isGridTile
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: style.gradientColors,
                  )
                : null,
            color: isGridTile
                ? null
                : (isDark ? AppColors.darkSurface : Colors.white),
            border: Border.all(
              color: isGridTile
                  ? style.borderColor
                  : (isDark
                      ? const Color(0x3D818CF8)
                      : const Color(0xFFE2E8F0)),
              width: isGridTile ? 1.4 : 1,
            ),
          ),
          child: isGridTile
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(subject.icon, size: 34, color: style.iconColor),
                    const SizedBox(height: 10),
                    Text(
                      subject.shortName,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Icon(subject.icon, size: 28, color: style.iconColor),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        subject.name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: isDark ? Colors.white60 : const Color(0xFF64748B),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

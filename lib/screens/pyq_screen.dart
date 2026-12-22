import 'package:flutter/material.dart';
import '../data/subject_data.dart';
import '../widgets/year_card.dart';
import 'subject_screen.dart';

class PyqScreen extends StatelessWidget {
  const PyqScreen({super.key, required this.onGoHome});

  final VoidCallback onGoHome;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'PYQ',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ),
            IconButton(
              onPressed: onGoHome,
              tooltip: 'Home',
              icon: const Icon(Icons.home_rounded),
            ),
          ],
        ),
        const SizedBox(height: 12),
        for (final year in SubjectData.academicYears) ...[
          YearCard(
            year: year,
            subjectCount: SubjectData.subjectCountForYear(year.id),
            horizontal: true,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => SubjectScreen(year: year),
              ),
            ),
          ),
          const SizedBox(height: 14),
        ],
      ],
    );
  }
}

import '../models/paper_model.dart';
import 'subject_data.dart';

class PaperData {
  PaperData._();

  static const List<int> defaultExamYears = [2024, 2023, 2022, 2021];

  /// Centralized mapping of local offline PDF asset paths.
  /// When a PDF is added to assets/pdfs/, map its paper key here:
  /// Example:
  ///   'anatomy_2024': 'assets/pdfs/first_year/anatomy/anatomy_2024.pdf',
  static const Map<String, String> localPdfMap = {
  'anatomy_2024': 'assets/pdfs/first_year/anatomy/anatomy_2024.pdf',
    // Add bundled PDF paths here when ready for offline distribution.
  };

  static List<PaperModel> getPapersForSubject(String subjectId) {
    final subjectExists = SubjectData.subjects.any((s) => s.id == subjectId);
    if (!subjectExists) return const [];

    return defaultExamYears.map((examYear) {
      final key = '${subjectId}_$examYear';
      return PaperModel(
        id: key,
        subjectId: subjectId,
        examYear: examYear,
        title: '$examYear',
        subtitle: 'Annual Examination (Question Paper)',
        pdfAssetPath: localPdfMap[key],
      );
    }).toList(growable: false);
  }
}

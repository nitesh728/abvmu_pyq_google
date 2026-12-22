class PaperModel {
  const PaperModel({
    required this.id,
    required this.subjectId,
    required this.examYear,
    required this.title,
    required this.subtitle,
    this.pdfAssetPath,
  });

  final String id;
  final String subjectId;
  final int examYear;
  final String title;
  final String subtitle;

  /// Offline asset path inside assets/pdfs/ when available.
  /// Leave null to trigger the Coming Soon dialog cleanly.
  final String? pdfAssetPath;

  bool get hasLocalPdf => pdfAssetPath != null && pdfAssetPath!.trim().isNotEmpty;
}

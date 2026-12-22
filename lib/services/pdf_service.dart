import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import '../models/paper_model.dart';
import '../screens/pdf_viewer_screen.dart';
import '../widgets/coming_soon_dialog.dart';

class PdfService {
  PdfService._();

  /// Checks whether the bundled PDF asset exists in the APK/AAB.
  static Future<bool> isAssetAvailable(String? assetPath) async {
    if (assetPath == null || assetPath.trim().isEmpty) return false;
    try {
      await rootBundle.load(assetPath);
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Copies a bundled PDF asset to a temporary file so the native PDF viewer
  /// can render it smoothly offline.
  static Future<String> loadAssetToTempFile(String assetPath) async {
    final byteData = await rootBundle.load(assetPath);
    final tempDir = await getTemporaryDirectory();
    final safeFileName = assetPath.split('/').last;
    final file = File('${tempDir.path}/$safeFileName');
    await file.writeAsBytes(
      byteData.buffer.asUint8List(
        byteData.offsetInBytes,
        byteData.lengthInBytes,
      ),
      flush: true,
    );
    return file.path;
  }

  /// Opens the offline PDF viewer if available, otherwise shows Coming Soon!
  static Future<void> openPaper({
    required BuildContext context,
    required PaperModel paper,
    required String subjectName,
  }) async {
    final available = await isAssetAvailable(paper.pdfAssetPath);
    if (!context.mounted) return;

    if (!available) {
      await ComingSoonDialog.show(context);
      return;
    }

    try {
      final localPath = await loadAssetToTempFile(paper.pdfAssetPath!);
      if (!context.mounted) return;

      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => PdfViewerScreen(
            title: '$subjectName (${paper.examYear})',
            localFilePath: localPath,
          ),
        ),
      );
    } catch (_) {
      if (!context.mounted) return;
      await ComingSoonDialog.show(context);
    }
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

/// Displays locally bundled offline PDF files with zero advertisements.
class PdfViewerScreen extends StatefulWidget {
  const PdfViewerScreen({
    super.key,
    required this.title,
    required this.localFilePath,
  });

  final String title;
  final String localFilePath;

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  int _totalPages = 0;
  int _currentPage = 0;
  String? _errorMessage;
static const _screenSecurityChannel = MethodChannel('medpyq/screen_security');

@override
void initState() {
  super.initState();
  _screenSecurityChannel.invokeMethod<void>('enable').catchError((_) {});
}

@override
void dispose() {
  _screenSecurityChannel.invokeMethod<void>('disable').catchError((_) {});
  super.dispose();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          if (_totalPages > 0)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Text('${_currentPage + 1} / $_totalPages'),
              ),
            ),
        ],
      ),
      body: _errorMessage != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _errorMessage!,
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : PDFView(
              filePath: widget.localFilePath,
              enableSwipe: true,
              autoSpacing: true,
              pageFling: true,
              onRender: (pages) {
                if (mounted) setState(() => _totalPages = pages ?? 0);
              },
              onPageChanged: (page, total) {
                if (mounted) {
                  setState(() {
                    _currentPage = page ?? 0;
                    _totalPages = total ?? _totalPages;
                  });
                }
              },
              onError: (_) {
                if (mounted) {
                  setState(() {
                    _errorMessage =
                        'Unable to display this question paper PDF.';
                  });
                }
              },
            ),
    );
  }
}

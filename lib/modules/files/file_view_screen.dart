import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mr_mm/modules/files/files_screen.dart';
import 'package:mr_mm/shared/components.dart';
import 'package:printing/printing.dart';
import 'package:http/http.dart' as http; // Add this for network requests

class FileViewScreen extends StatelessWidget {
  final File? file; // Now optional
  final String? fileUrl; // Add this for network files
  final bool isPdf;

  const FileViewScreen({
    super.key,
    this.file,
    this.fileUrl,
    required this.isPdf,
  });

  Future<void> printFile() async {
    try {
      if (isPdf) {
        final bytes = file != null
            ? file!.readAsBytesSync()
            : await http.readBytes(Uri.parse(fileUrl!));
        await Printing.layoutPdf(onLayout: (format) => bytes);
      } else {
        // ... (rest of the printing logic remains the same)
      }
    } catch (e) {
      print("Error printing file: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: isPdf ? 'PDF' : 'Image',
      onBack: () => navigateTo(context, const FilesScreen()),
      body: isPdf
          ? PdfPreview(
              loadingWidget: const LoadingMessage(),
              onError: (_, __) => _failed,
              scrollViewDecoration: BoxDecoration(color: context.colors.paper),
              build: (format) async => file != null
                  ? file!.readAsBytesSync()
                  : await http.readBytes(Uri.parse(fileUrl!)),
            )
          : Center(
              child: file != null
                  ? Image.file(file!)
                  : Image.network(fileUrl!, errorBuilder: (_, __, ___) => _failed),
            ),
    );
  }

  static const _failed = EmptyMessage(
    icon: Icons.broken_image_outlined,
    title: 'This file could not be opened',
    hint: 'Check your connection and open it again.',
  );
}

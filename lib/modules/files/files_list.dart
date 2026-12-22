import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:mr_mm/modules/files/file_row.dart';
import 'package:mr_mm/modules/files/file_view_screen.dart';
import 'package:mr_mm/shared/components.dart';

/// Shows the stored file records: name, url and uploadedAt.
class FilesList extends StatelessWidget {
  final List<Map<String, dynamic>> files;

  const FilesList({super.key, required this.files});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
      child: AppCard(
        padding: EdgeInsets.zero,
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: files.length,
          separatorBuilder: (_, __) => const Divider(indent: 78),
          itemBuilder: (context, index) {
            final String name = files[index]['name'];
            final String url = files[index]['url'];
            final uploadedAt = files[index]['uploadedAt'];
            final isPdf = name.endsWith('.pdf');
            return FileRow(
              name: name,
              isPdf: isPdf,
              url: url,
              uploadedAt: uploadedAt is Timestamp ? uploadedAt.toDate() : null,
              onTap: () => navigateTo(
                  context, FileViewScreen(fileUrl: url, isPdf: isPdf)),
            );
          },
        ),
      ),
    );
  }
}

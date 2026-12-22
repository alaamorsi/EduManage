import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mr_mm/shared/components.dart';

/// One uploaded file, with a type badge or the picture itself.
class FileRow extends StatelessWidget {
  final String name;
  final bool isPdf;
  final String url;
  final DateTime? uploadedAt;
  final VoidCallback onTap;

  const FileRow({
    super.key,
    required this.name,
    required this.isPdf,
    required this.url,
    this.uploadedAt,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final type = isPdf ? 'PDF' : 'Image';
    final added = uploadedAt == null
        ? ''
        : ', added ${DateFormat('d MMM y').format(uploadedAt!)}';
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
        child: Row(
          children: [
            _badge(),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleSmall),
                  const SizedBox(height: 2),
                  Text('$type$added', style: context.text.bodySmall!.tabular),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right, size: 22, color: context.colors.muted),
          ],
        ),
      ),
    );
  }

  Widget _badge() {
    const size = 48.0;
    const image = IconBadge(icon: Icons.image_outlined, tone: 0, size: size);
    return ExcludeSemantics(
      child: isPdf
          ? const IconBadge(
              icon: Icons.picture_as_pdf_outlined, tone: 2, size: size)
          : ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.small),
              child: Image.network(
                url,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => image,
              ),
            ),
    );
  }
}

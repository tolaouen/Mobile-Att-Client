import 'package:flutter/material.dart';

class AttachmentPicker extends StatelessWidget {
  const AttachmentPicker({
    super.key,
    required this.fileName,
    required this.onPick,
  });

  final String fileName;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Attachment', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: onPick,
          icon: const Icon(Icons.upload_file_rounded),
          label: Text(fileName.isEmpty ? 'Upload mock attachment' : fileName),
        ),
        const SizedBox(height: 8),
        const Text('Allowed: JPG, JPEG, PNG, PDF up to 5 MB'),
      ],
    );
  }
}

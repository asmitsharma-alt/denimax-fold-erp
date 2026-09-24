import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:signature/signature.dart';
import '../constants/app_colors.dart';

class SignatureDialog extends StatefulWidget {
  final String title;
  final String subtitle;

  const SignatureDialog({
    super.key,
    this.title = 'Digital Signature / S Pen Sign-off',
    this.subtitle = 'Capture customer gate-pass signature or inspection sign-off',
  });

  static Future<String?> show(BuildContext context, {String? title, String? subtitle}) {
    return showDialog<String>(
      context: context,
      builder: (ctx) => SignatureDialog(
        title: title ?? 'Digital Signature / S Pen Sign-off',
        subtitle: subtitle ?? 'Capture customer gate-pass signature or inspection sign-off',
      ),
    );
  }

  @override
  State<SignatureDialog> createState() => _SignatureDialogState();
}

class _SignatureDialogState extends State<SignatureDialog> {
  late SignatureController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SignatureController(
      penStrokeWidth: 3,
      penColor: Colors.white,
      exportBackgroundColor: AppColors.surface,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      title: Row(
        children: [
          const Icon(Icons.draw_rounded, color: AppColors.primaryLight),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(widget.title, style: const TextStyle(fontSize: 16)),
                Text(widget.subtitle, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
          ),
        ],
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: SizedBox(
          width: double.maxFinite,
          height: 260,
          child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Signature(
                    controller: _controller,
                    backgroundColor: AppColors.background,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: () => _controller.clear(),
                  icon: const Icon(Icons.clear, size: 16, color: AppColors.error),
                  label: const Text('Clear', style: TextStyle(color: AppColors.error)),
                ),
                const Text(
                  'Supports S Pen / Stylus / Finger touch',
                  style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton.icon(
          onPressed: () async {
            if (_controller.isNotEmpty) {
              final Uint8List? data = await _controller.toPngBytes();
              if (data != null && context.mounted) {
                final base64String = base64Encode(data);
                Navigator.of(context).pop(base64String);
              }
            } else {
              Navigator.of(context).pop();
            }
          },
          icon: const Icon(Icons.check, size: 18),
          label: const Text('Save Signature'),
        ),
      ],
    );
  }
}

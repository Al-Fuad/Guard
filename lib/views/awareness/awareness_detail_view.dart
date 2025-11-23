import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:get/get.dart';

import '../../models/awareness_content_model.dart';
import '../../theme/app_theme.dart';

class AwarenessDetailView extends StatelessWidget {
  const AwarenessDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final AwarenessContentModel item =
        Get.arguments as AwarenessContentModel? ??
        AwarenessContentModel(
          id: '',
          title: 'Awareness',
          bodyMarkdown: 'Content not available.',
          category: 'General',
        );

    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: AppColors.accentBlue.withOpacity(0.1),
                    ),
                    child: Text(
                      item.category,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.accentBlue,
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (item.sourceUrl != null && item.sourceUrl!.isNotEmpty)
                    Text(
                      'Source',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.blueAccent,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Markdown(
                  data: item.bodyMarkdown,
                  styleSheet: MarkdownStyleSheet.fromTheme(
                    Theme.of(context),
                  ).copyWith(p: Theme.of(context).textTheme.bodyMedium),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

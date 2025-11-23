import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/awareness_controller.dart';
import '../../models/awareness_content_model.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_theme.dart';

class AwarenessView extends GetView<AwarenessController> {
  const AwarenessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool loading = controller.isLoading.value;
      final List<AwarenessContentModel> items = controller.items;

      return RefreshIndicator(
        onRefresh: controller.loadContent,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
          children: <Widget>[
            Row(
              children: <Widget>[
                const Icon(
                  Icons.lightbulb_outline,
                  color: AppColors.accentBlue,
                ),
                const SizedBox(width: 8),
                Text(
                  'Cyber Awareness',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (loading && items.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: CircularProgressIndicator(),
                ),
              ),
            if (!loading && items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: Column(
                  children: const <Widget>[
                    Icon(
                      Icons.school_outlined,
                      size: 40,
                      color: AppColors.accentBlue,
                    ),
                    SizedBox(height: 12),
                    Text('No awareness content yet.'),
                  ],
                ),
              ),
            ...items.map((AwarenessContentModel item) {
              return Card(
                child: ListTile(
                  title: Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(item.category),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    Get.toNamed(AppRoutes.awarenessDetail, arguments: item);
                  },
                ),
              );
            }),
          ],
        ),
      );
    });
  }
}

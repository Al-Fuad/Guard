import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/feed_controller.dart';
import '../../models/report_model.dart';
import '../../theme/app_theme.dart';

class FeedView extends GetView<FeedController> {
  const FeedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool loading = controller.isLoading.value;
      final List<ReportModel> items = controller.reports;

      return RefreshIndicator(
        onRefresh: controller.loadReports,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
          children: <Widget>[
            _buildHeader(context),
            const SizedBox(height: 12),
            _buildFilters(context),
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
                      Icons.security_outlined,
                      size: 40,
                      color: AppColors.accentBlue,
                    ),
                    SizedBox(height: 12),
                    Text('No reports yet. Be the first to report a case.'),
                  ],
                ),
              ),
            ...items.map(_buildReportCard),
          ],
        ),
      );
    });
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.accentGreen, width: 1.5),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x5522C55E),
                blurRadius: 14,
                spreadRadius: 2,
              ),
            ],
          ),
          child: const Icon(
            Icons.shield_outlined,
            color: AppColors.accentGreen,
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Community Feed',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                'See recent cybercrime reports shared by the community.',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFilters(BuildContext context) {
    final String selected = controller.selectedCategory.value;
    final bool verifiedOnly = controller.verifiedOnly.value;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: FeedController.categories.map((String category) {
              final bool isSelected = category == selected;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(category),
                  selected: isSelected,
                  onSelected: (_) => controller.setCategoryFilter(category),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            const Icon(
              Icons.verified_outlined,
              size: 18,
              color: AppColors.accentBlue,
            ),
            const SizedBox(width: 6),
            const Text('Verified only'),
            const Spacer(),
            Switch(value: verifiedOnly, onChanged: controller.setVerifiedOnly),
          ],
        ),
      ],
    );
  }

  Widget _buildReportCard(ReportModel report) {
    return Card(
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
                    gradient: const LinearGradient(
                      colors: <Color>[
                        AppColors.accentBlue,
                        AppColors.accentGreen,
                      ],
                    ),
                  ),
                  child: Text(
                    report.category,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: _statusColor(report.status).withOpacity(0.12),
                  ),
                  child: Text(
                    report.status,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: _statusColor(report.status),
                    ),
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.lock_outline,
                  size: 16,
                  color: report.anonymous ? Colors.amber : Colors.transparent,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              report.title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              report.description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  _formatDate(report.createdAt.toLocal()),
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                Row(
                  children: <Widget>[
                    _ReactionButton(
                      icon: Icons.thumb_up_alt_outlined,
                      label: report.likeCount.toString(),
                      color: AppColors.accentGreen,
                      onTap: () => controller.toggleReaction(report, true),
                    ),
                    const SizedBox(width: 12),
                    _ReactionButton(
                      icon: Icons.thumb_down_alt_outlined,
                      label: report.dislikeCount.toString(),
                      color: AppColors.danger,
                      onTap: () => controller.toggleReaction(report, false),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Color _statusColor(String status) {
    switch (status) {
      case 'Verified':
        return AppColors.accentGreen;
      case 'Spam':
        return AppColors.danger;
      default:
        return AppColors.accentBlue;
    }
  }

  static String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}

class _ReactionButton extends StatelessWidget {
  const _ReactionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(40),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: color.withOpacity(0.12),
        ),
        child: Row(
          children: <Widget>[
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

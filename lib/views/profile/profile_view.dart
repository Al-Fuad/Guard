import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../controllers/profile_controller.dart';
import '../../models/report_model.dart';
import '../../theme/app_theme.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();

    return Obx(() {
      final profile = controller.profile.value;
      final bool isCurrent = controller.isCurrentUser.value;
      final bool isFollowing = controller.isFollowing.value;
      final List<ReportModel> reports = controller.reports;

      return Scaffold(
        appBar: AppBar(
          title: Text(isCurrent ? 'My Profile' : 'Profile'),
          actions: <Widget>[
            if (isCurrent)
              IconButton(
                icon: const Icon(Icons.logout),
                onPressed: authController.signOut,
              ),
          ],
        ),
        body: profile == null
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
                children: <Widget>[
                  _buildHeader(profile, isCurrent, isFollowing),
                  const SizedBox(height: 16),
                  Text(
                    'Reports',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (reports.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Text(
                        isCurrent
                            ? 'You have not submitted any reports yet.'
                            : 'No reports from this user yet.',
                      ),
                    )
                  else
                    ...reports.map(_buildReportTile),
                ],
              ),
      );
    });
  }

  Widget _buildHeader(profile, bool isCurrent, bool isFollowing) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppColors.accentBlue.withOpacity(0.1),
                  child: const Icon(
                    Icons.person_outline,
                    color: AppColors.accentBlue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        profile.username,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        profile.bio ?? 'No bio yet.',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (!isCurrent)
                  ElevatedButton(
                    onPressed: Get.find<ProfileController>().toggleFollow,
                    child: Text(isFollowing ? 'Unfollow' : 'Follow'),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                _StatChip(
                  label: 'Reports',
                  value: profile.reportCount.toString(),
                ),
                _StatChip(
                  label: 'Total likes',
                  value: profile.totalLikes.toString(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReportTile(ReportModel report) {
    return Card(
      child: ListTile(
        title: Text(report.title),
        subtitle: Text(
          report.description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(
                  Icons.thumb_up_alt_outlined,
                  size: 14,
                  color: AppColors.accentGreen,
                ),
                const SizedBox(width: 4),
                Text(report.likeCount.toString()),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${report.createdAt.year}-${report.createdAt.month.toString().padLeft(2, '0')}-${report.createdAt.day.toString().padLeft(2, '0')}',
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}

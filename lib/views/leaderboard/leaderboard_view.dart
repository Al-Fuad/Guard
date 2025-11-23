import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/leaderboard_controller.dart';
import '../../models/profile_model.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_theme.dart';

class LeaderboardView extends GetView<LeaderboardController> {
  const LeaderboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool loading = controller.isLoading.value;
      final List<ProfileModel> leaders = controller.leaders;

      return RefreshIndicator(
        onRefresh: controller.loadLeaderboard,
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
          itemCount: leaders.length + 1,
          itemBuilder: (BuildContext context, int index) {
            if (index == 0) {
              return Row(
                children: <Widget>[
                  const Icon(
                    Icons.leaderboard_outlined,
                    color: AppColors.accentBlue,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Top Contributors',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              );
            }

            if (loading && leaders.isEmpty) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(child: CircularProgressIndicator()),
              );
            }

            final ProfileModel profile = leaders[index - 1];
            final int rank = index;

            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.accentBlue.withOpacity(0.1),
                  child: Text(
                    rank.toString(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.accentBlue,
                    ),
                  ),
                ),
                title: Text(profile.username),
                subtitle: Text(
                  'Likes: ${profile.totalLikes} • Reports: ${profile.reportCount}',
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  Get.toNamed(
                    AppRoutes.profile,
                    arguments: <String, dynamic>{'userId': profile.id},
                  );
                },
              ),
            );
          },
        ),
      );
    });
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/home_controller.dart';
import '../../routes/app_routes.dart';
import '../awareness/awareness_view.dart';
import '../feed/feed_view.dart';
import '../leaderboard/leaderboard_view.dart';
import '../profile/profile_view.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  static const List<String> _titles = <String>[
    'Feed',
    'Awareness',
    'Leaderboard',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = <Widget>[
      const FeedView(),
      const AwarenessView(),
      const LeaderboardView(),
      const ProfileView(),
    ];

    return Obx(() {
      final int index = controller.currentIndex.value;
      return Scaffold(
        extendBody: true,
        appBar: AppBar(title: Text(_titles[index])),
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: pages[index],
        ),
        floatingActionButton: index == 0
            ? FloatingActionButton.extended(
                onPressed: () => Get.toNamed(AppRoutes.report),
                icon: const Icon(Icons.add),
                label: const Text('Report'),
              )
            : null,
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.black.withOpacity(0.35),
                blurRadius: 24,
                offset: const Offset(0, -6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: BottomNavigationBar(
              currentIndex: index,
              onTap: controller.changeTab,
              type: BottomNavigationBarType.fixed,
              items: const <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: Icon(Icons.dynamic_feed_outlined),
                  label: 'Feed',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.school_outlined),
                  label: 'Awareness',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.leaderboard_outlined),
                  label: 'Leaderboard',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

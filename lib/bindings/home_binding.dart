import 'package:get/get.dart';

import '../controllers/awareness_controller.dart';
import '../controllers/feed_controller.dart';
import '../controllers/home_controller.dart';
import '../controllers/leaderboard_controller.dart';
import '../controllers/profile_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<HomeController>(HomeController(), permanent: true);
    Get.lazyPut<FeedController>(() => FeedController(), fenix: true);
    Get.lazyPut<LeaderboardController>(
      () => LeaderboardController(),
      fenix: true,
    );
    Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);
    Get.lazyPut<AwarenessController>(() => AwarenessController(), fenix: true);
  }
}

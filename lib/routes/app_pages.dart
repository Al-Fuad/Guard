import 'package:get/get.dart';

import '../bindings/home_binding.dart';
import '../routes/app_routes.dart';
import '../views/auth/login_view.dart';
import '../views/auth/signup_view.dart';
import '../views/home/home_view.dart';
import '../views/report/report_view.dart';
import '../views/awareness/awareness_detail_view.dart';
import '../views/profile/profile_view.dart';
import '../views/splash/splash_view.dart';

class AppPages {
  AppPages._();

  static const String initial = AppRoutes.splash;

  static final List<GetPage<dynamic>> routes = <GetPage<dynamic>>[
    GetPage(name: AppRoutes.splash, page: () => const SplashView()),
    GetPage(name: AppRoutes.login, page: () => const LoginView()),
    GetPage(name: AppRoutes.signup, page: () => const SignupView()),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(name: AppRoutes.report, page: () => const ReportView()),
    GetPage(
      name: AppRoutes.awarenessDetail,
      page: () => const AwarenessDetailView(),
    ),
    GetPage(name: AppRoutes.profile, page: () => const ProfileView()),
  ];
}

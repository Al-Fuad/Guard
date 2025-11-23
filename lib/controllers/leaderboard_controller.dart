import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/profile_model.dart';

class LeaderboardController extends GetxController {
  final SupabaseClient _client = Supabase.instance.client;

  final RxList<ProfileModel> leaders = <ProfileModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadLeaderboard();
  }

  Future<void> loadLeaderboard() async {
    try {
      isLoading.value = true;
      final dynamic response = await _client
          .from('profiles')
          .select()
          .order('total_likes', ascending: false)
          .order('report_count', ascending: false)
          .limit(20);

      if (response is List) {
        leaders.assignAll(
          response
              .map(
                (dynamic e) => ProfileModel.fromMap(e as Map<String, dynamic>),
              )
              .toList(),
        );
      }
    } catch (_) {
      // Errors can be surfaced via UI.
    } finally {
      isLoading.value = false;
    }
  }
}

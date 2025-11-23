import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/profile_model.dart';
import '../models/report_model.dart';

class ProfileController extends GetxController {
  final SupabaseClient _client = Supabase.instance.client;

  final Rxn<ProfileModel> profile = Rxn<ProfileModel>();
  final RxList<ReportModel> reports = <ReportModel>[].obs;
  final RxBool isCurrentUser = true.obs;
  final RxBool isFollowing = false.obs;

  String? _viewedUserId;

  @override
  void onInit() {
    super.onInit();
    _initProfile();
  }

  Future<void> _initProfile() async {
    final Map<String, dynamic>? args = Get.arguments as Map<String, dynamic>?;
    final String? argUserId = args != null ? args['userId'] as String? : null;

    final user = _client.auth.currentUser;
    if (user == null && argUserId == null) {
      return;
    }

    _viewedUserId = argUserId ?? user?.id;
    isCurrentUser.value = argUserId == null || argUserId == user?.id;

    await Future.wait<void>(<Future<void>>[
      _loadProfile(),
      _loadReports(),
      if (!isCurrentUser.value) _checkFollowing(),
    ]);
  }

  Future<void> _loadProfile() async {
    if (_viewedUserId == null) return;
    final String userId = _viewedUserId!;
    final response = await _client
        .from('profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();
    if (response != null) {
      profile.value = ProfileModel.fromMap(response);
    }
  }

  Future<void> _loadReports() async {
    if (_viewedUserId == null) return;
    final String userId = _viewedUserId!;

    final response = await _client
        .from('reports')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    reports.assignAll(
      response
          .map((dynamic e) => ReportModel.fromMap(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Future<void> _checkFollowing() async {
    final user = _client.auth.currentUser;
    if (user == null || _viewedUserId == null) return;

    final String viewedId = _viewedUserId!;

    final existing = await _client
        .from('follows')
        .select()
        .eq('follower_id', user.id)
        .eq('followed_id', viewedId)
        .maybeSingle();

    isFollowing.value = existing != null;
  }

  Future<void> toggleFollow() async {
    final user = _client.auth.currentUser;
    if (user == null || _viewedUserId == null || isCurrentUser.value) return;

    final String viewedId = _viewedUserId!;

    try {
      if (isFollowing.value) {
        await _client
            .from('follows')
            .delete()
            .eq('follower_id', user.id)
            .eq('followed_id', viewedId);
        isFollowing.value = false;
      } else {
        await _client.from('follows').insert(<String, dynamic>{
          'follower_id': user.id,
          'followed_id': viewedId,
        });
        isFollowing.value = true;
      }
    } catch (_) {
      // Handle via UI if needed.
    }
  }
}

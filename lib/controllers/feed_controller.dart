import 'dart:async';

import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/report_model.dart';

class FeedController extends GetxController {
  final SupabaseClient _client = Supabase.instance.client;

  final RxList<ReportModel> reports = <ReportModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString selectedCategory = 'All'.obs;
  final RxBool verifiedOnly = false.obs;

  RealtimeChannel? _reportsChannel;

  static const List<String> categories = <String>[
    'All',
    'Phishing',
    'Malware',
    'Fraud',
    'Scam',
    'Other',
  ];

  @override
  void onInit() {
    super.onInit();
    loadReports();
    _subscribeToRealtime();
  }

  @override
  void onClose() {
    if (_reportsChannel != null) {
      _client.removeChannel(_reportsChannel!);
    }
    super.onClose();
  }

  Future<void> loadReports() async {
    try {
      isLoading.value = true;
      dynamic query = _client
          .from('reports')
          .select()
          .order('created_at', ascending: false);

      if (verifiedOnly.value) {
        query = query.eq('status', 'Verified');
      }
      if (selectedCategory.value != 'All') {
        query = query.eq('category', selectedCategory.value);
      }

      final response = await query;
      if (response is List) {
        reports.assignAll(
          response
              .map(
                (dynamic e) => ReportModel.fromMap(e as Map<String, dynamic>),
              )
              .toList(),
        );
      }
    } catch (_) {
      // Errors are surfaced via GetX snackbars in the UI when needed.
    } finally {
      isLoading.value = false;
    }
  }

  void setCategoryFilter(String category) {
    selectedCategory.value = category;
    loadReports();
  }

  void setVerifiedOnly(bool value) {
    verifiedOnly.value = value;
    loadReports();
  }

  Future<void> toggleReaction(ReportModel report, bool isLike) async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    final String userId = user.id;
    final String reportId = report.id;

    try {
      // Fetch existing like/dislike if any.
      final existing = await _client
          .from('likes')
          .select()
          .eq('user_id', userId)
          .eq('report_id', reportId)
          .maybeSingle();

      int likeCount = report.likeCount;
      int dislikeCount = report.dislikeCount;

      if (existing == null) {
        // New reaction.
        await _client.from('likes').insert(<String, dynamic>{
          'user_id': userId,
          'report_id': reportId,
          'type': isLike,
        });
        if (isLike) {
          likeCount++;
        } else {
          dislikeCount++;
        }
      } else {
        final bool previousType = existing['type'] as bool;
        if (previousType == isLike) {
          // Undo reaction.
          await _client
              .from('likes')
              .delete()
              .eq('user_id', userId)
              .eq('report_id', reportId);
          if (isLike) {
            likeCount--;
          } else {
            dislikeCount--;
          }
        } else {
          // Switch reaction.
          await _client
              .from('likes')
              .update(<String, dynamic>{'type': isLike})
              .eq('user_id', userId)
              .eq('report_id', reportId);
          if (isLike) {
            likeCount++;
            dislikeCount--;
          } else {
            likeCount--;
            dislikeCount++;
          }
        }
      }

      await _client
          .from('reports')
          .update(<String, dynamic>{
            'like_count': likeCount,
            'dislike_count': dislikeCount,
          })
          .eq('id', reportId);

      final ReportModel updated = report.copyWith(
        likeCount: likeCount,
        dislikeCount: dislikeCount,
      );
      final int index = reports.indexWhere(
        (ReportModel r) => r.id == report.id,
      );
      if (index != -1) {
        reports[index] = updated;
      }
    } catch (_) {
      // Swallow errors here; UI can handle with snackbars if desired.
    }
  }

  void _subscribeToRealtime() {
    _reportsChannel = _client.channel('public:reports');

    _reportsChannel!
      ..onPostgresChanges(
        event: PostgresChangeEvent.insert,
        schema: 'public',
        table: 'reports',
        callback: (PostgresChangePayload payload) {
          loadReports();
        },
      )
      ..onPostgresChanges(
        event: PostgresChangeEvent.update,
        schema: 'public',
        table: 'reports',
        callback: (PostgresChangePayload payload) {
          loadReports();
        },
      )
      ..subscribe();
  }
}

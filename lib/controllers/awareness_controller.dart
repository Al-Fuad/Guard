import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/awareness_content_model.dart';

class AwarenessController extends GetxController {
  final SupabaseClient _client = Supabase.instance.client;

  final RxList<AwarenessContentModel> items = <AwarenessContentModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadContent();
  }

  Future<void> loadContent() async {
    try {
      isLoading.value = true;
      final response = await _client
          .from('awareness_content')
          .select()
          .order('id', ascending: false);

      if (response is List) {
        items.assignAll(
          response
              .map(
                (dynamic e) =>
                    AwarenessContentModel.fromMap(e as Map<String, dynamic>),
              )
              .toList(),
        );
      }
    } catch (_) {
      // Errors can be handled by UI.
    } finally {
      isLoading.value = false;
    }
  }
}

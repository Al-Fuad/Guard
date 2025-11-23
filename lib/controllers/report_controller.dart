import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ReportController extends GetxController {
  final SupabaseClient _client = Supabase.instance.client;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  final RxString selectedCategory = ''.obs;
  final RxBool anonymous = false.obs;
  final RxBool isSubmitting = false.obs;

  static const List<String> categories = <String>[
    'Phishing',
    'Malware',
    'Fraud',
    'Scam',
    'Other',
  ];

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }

  Future<void> submitReport() async {
    final user = _client.auth.currentUser;
    if (user == null) {
      Get.snackbar('Not authenticated', 'Please log in to submit a report');
      return;
    }

    if (!formKey.currentState!.validate()) {
      return;
    }

    if (selectedCategory.value.isEmpty) {
      Get.snackbar('Missing category', 'Please select a category');
      return;
    }

    try {
      isSubmitting.value = true;

      final now = DateTime.now().toUtc();

      await _client.from('reports').insert(<String, dynamic>{
        'user_id': user.id,
        'title': titleController.text.trim(),
        'description': descriptionController.text.trim(),
        'category': selectedCategory.value,
        'status': 'Pending',
        'like_count': 0,
        'dislike_count': 0,
        'created_at': now.toIso8601String(),
        'anonymous': anonymous.value,
      });

      final profile = await _client
          .from('profiles')
          .select('report_count')
          .eq('id', user.id)
          .maybeSingle();

      if (profile != null) {
        final int currentCount = (profile['report_count'] as int?) ?? 0;
        await _client
            .from('profiles')
            .update(<String, dynamic>{'report_count': currentCount + 1})
            .eq('id', user.id);
      }

      Get.back();
      Get.snackbar(
        'Report submitted',
        'Your report has been created',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (_) {
      Get.snackbar(
        'Error',
        'Failed to submit report',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isSubmitting.value = false;
    }
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/report_controller.dart';

class ReportView extends StatelessWidget {
  const ReportView({super.key});

  @override
  Widget build(BuildContext context) {
    final ReportController controller = Get.put(ReportController());

    return Scaffold(
      appBar: AppBar(title: const Text('New Report')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextFormField(
                  controller: controller.titleController,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    hintText: 'Short summary of the incident',
                  ),
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a title';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: controller.descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    hintText: 'Describe what happened in detail',
                  ),
                  maxLines: 6,
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a description';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: ReportController.categories
                      .map(
                        (String c) =>
                            DropdownMenuItem<String>(value: c, child: Text(c)),
                      )
                      .toList(),
                  value: controller.selectedCategory.value.isEmpty
                      ? null
                      : controller.selectedCategory.value,
                  onChanged: (String? value) {
                    if (value != null) {
                      controller.selectedCategory.value = value;
                    }
                  },
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return 'Please choose a category';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Obx(() {
                  final bool isAnonymous = controller.anonymous.value;
                  return SwitchListTile.adaptive(
                    value: isAnonymous,
                    onChanged: (bool value) =>
                        controller.anonymous.value = value,
                    title: const Text('Submit anonymously'),
                    subtitle: const Text(
                      'Your report will be linked to your account but your profile is hidden publicly.',
                    ),
                  );
                }),
                const SizedBox(height: 24),
                Obx(() {
                  final bool submitting = controller.isSubmitting.value;
                  return ElevatedButton.icon(
                    onPressed: submitting ? null : controller.submitReport,
                    icon: submitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.send_outlined),
                    label: const Text('Submit report'),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

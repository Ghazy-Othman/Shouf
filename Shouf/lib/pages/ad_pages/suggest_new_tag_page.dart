import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:plat/pages/ad_pages/controller/suggest_new_tag_controller.dart';

class SuggestNewTagPage extends StatelessWidget {
  SuggestNewTagPage({super.key});

  final SuggestNewTagController controller = Get.put(SuggestNewTagController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Suggest New Tag")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "Please suggest a clear tag name.\nAvoid bad words or misspelling.",
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onBackground,
              ),
              textAlign: TextAlign.center,
            ),
            24.verticalSpace,

            // Tag input field
            TextField(
              controller: controller.tagController,
              decoration: const InputDecoration(
                labelText: "New Tag",
                hintText: "Enter your tag idea",
                prefixIcon: Icon(Icons.tag),
              ),
            ),
            24.verticalSpace,

            // Submit button
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: controller.isSubmitting.value
                      ? null
                      : controller.submitTag,
                  icon: controller.isSubmitting.value
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.send),
                  label: Text(
                    controller.isSubmitting.value ? "Submitting..." : "Submit",
                  ),
                ),
              ),
            ),

            30.verticalSpace,

            Obx(() {
              if (controller.message.isEmpty) {
                return SizedBox();
              }
              return Text(controller.message.value);
            }),

            8.verticalSpace,
            Obx(() {
              if (controller.message.isEmpty) {
                return SizedBox();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Matched Tags : '),
                  8.verticalSpace,
                  _buildMatchedTags(),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildMatchedTags() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: controller.matched.map((match) => Text("${match['tag']} with score : ${match['score']}")).toList(),
    );
  }
}

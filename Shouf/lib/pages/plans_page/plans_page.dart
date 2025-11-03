import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plat/pages/plans_page/controller/plans_page_controller.dart';

class PlansPage extends StatelessWidget {
  const PlansPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Get.put(PlansController());

    return Scaffold(
      appBar: AppBar(title: const Text("Choose Your Plan"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(
          () => SingleChildScrollView(
            child: Column(
              children: [
                _buildPlanCard(
                  theme: theme,
                  title: "Starter Plan",
                  price: "\$9.99 / month",
                  description: [
                    "Publish unlimited ads",
                    "Manage ads (edit, delete, track)",
                    "Basic support",
                  ],
                  isSelected: controller.selectedPlan.value == "Starter",
                  onTap: () => controller.selectPlan("Starter"),
                  onFreeTrial: () => controller.startFreeTrial("Starter"),
                ),
                const SizedBox(height: 20),
                _buildPlanCard(
                  theme: theme,
                  title: "Pro AI Plan",
                  price: "\$19.99 / month",
                  description: [
                    "Everything in Starter Plan",
                    "Improve ad texts with AI",
                    "Smart tags suggestion with AI",
                    "Priority support & faster approval",
                  ],
                  isSelected: controller.selectedPlan.value == "Pro AI",
                  onTap: () => controller.selectPlan("Pro AI"),
                  onFreeTrial: () => controller.startFreeTrial("Pro AI"),
                  isPopular: true,
                ),
                const SizedBox(height: 30),

                // 📊 Comparison Table
                _buildComparisonTable(theme),

                const SizedBox(height: 30),

                // 💡 FAQ Accordion
                _buildFAQ(theme),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlanCard({
    required ThemeData theme,
    required String title,
    required String price,
    required List<String> description,
    required bool isSelected,
    required VoidCallback onTap,
    required VoidCallback onFreeTrial,
    bool isPopular = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: isSelected ? 8 : 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: isSelected ? theme.colorScheme.primary : Colors.grey,
            width: 2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              if (isPopular)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "Most Popular",
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              Text(
                title,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                price,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.secondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: description
                    .map(
                      (item) => Row(
                        children: [
                          Icon(
                            Icons.check,
                            color: theme.colorScheme.primary,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              item,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: onTap,
                child: Text(isSelected ? "Selected" : "Choose Plan"),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: onFreeTrial,
                child: const Text("Start 7-Day Free Trial"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 📊 Comparison Table
  Widget _buildComparisonTable(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Compare Plans",
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Table(
          border: TableBorder.all(color: Colors.grey),
          columnWidths: const {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(2),
            2: FlexColumnWidth(2),
          },
          children: [
            TableRow(
              decoration: BoxDecoration(color: theme.colorScheme.primary),
              children: [
                _buildTableCell("Features", theme, isHeader: true),
                _buildTableCell("Starter", theme, isHeader: true),
                _buildTableCell("Pro AI", theme, isHeader: true),
              ],
            ),
            _buildTableRow("Publish ads", true, true, theme),
            _buildTableRow("Manage ads", true, true, theme),
            _buildTableRow("AI text improvement", false, true, theme),
            _buildTableRow("AI tags suggestion", false, true, theme),
            _buildTableRow("Priority support", false, true, theme),
          ],
        ),
      ],
    );
  }

  TableRow _buildTableRow(
    String feature,
    bool starter,
    bool pro,
    ThemeData theme,
  ) {
    return TableRow(
      children: [
        _buildTableCell(feature, theme),
        _buildTableCell(
          starter ? "✔" : "—",
          theme,
          color: starter ? theme.colorScheme.primary : Colors.grey,
        ),
        _buildTableCell(
          pro ? "✔" : "—",
          theme,
          color: pro ? theme.colorScheme.primary : Colors.grey,
        ),
      ],
    );
  }

  Widget _buildTableCell(
    String text,
    ThemeData theme, {
    bool isHeader = false,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: isHeader
            ? theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              )
            : theme.textTheme.bodyMedium?.copyWith(color: color),
      ),
    );
  }

  /// 💡 FAQ Section
  Widget _buildFAQ(ThemeData theme) {
    return ExpansionPanelList.radio(
      elevation: 1,
      children: [
        ExpansionPanelRadio(
          value: "faq1",
          headerBuilder: (context, isExpanded) => ListTile(
            title: Text(
              "Can I cancel anytime?",
              style: theme.textTheme.bodyLarge,
            ),
          ),
          body: const ListTile(
            title: Text(
              "Yes, you can cancel your plan at any time from your account settings.",
            ),
          ),
        ),
        ExpansionPanelRadio(
          value: "faq2",
          headerBuilder: (context, isExpanded) => ListTile(
            title: Text(
              "Do I get a refund if I cancel early?",
              style: theme.textTheme.bodyLarge,
            ),
          ),
          body: const ListTile(
            title: Text(
              "No, refunds are not provided for partial months, but you keep access until expiry.",
            ),
          ),
        ),
        ExpansionPanelRadio(
          value: "faq3",
          headerBuilder: (context, isExpanded) => ListTile(
            title: Text(
              "Is the AI tool unlimited?",
              style: theme.textTheme.bodyLarge,
            ),
          ),
          body: const ListTile(
            title: Text(
              "Yes, with Pro AI Plan you can use the AI text and tag tools without limits.",
            ),
          ),
        ),
      ],
    );
  }
}

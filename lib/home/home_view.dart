import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scroll_controller/home/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        final allItems = controller.homeResponse;
        if (allItems.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        final categories = allItems.keys.toList()..sort();
        final selected = controller.selectedCategory.value;
        final displayedCategories =
        selected == null ? categories : [selected];

        return ListView(
          padding: const EdgeInsets.all(8),
          children: [
            // Horizontal chips with fixed height (reliable horizontal scroll)
            SizedBox(
              height: 56,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length + 1, // +1 for "All"
                itemBuilder: (context, index) {
                  if (index == 0) {
                    final isSelected = selected == null;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: ChoiceChip(
                        label: const Text('All'),
                        selected: isSelected,
                        onSelected: (_) => controller.clearSelection(),
                      ),
                    );
                  }
                  final title = categories[index - 1];
                  final isSelected = selected == title;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: ChoiceChip(
                      label: Text(title),
                      selected: isSelected,
                      onSelected: (_) => controller.toggleCategory(title),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            // Category sections (filtered if a chip is selected)
            ...displayedCategories.map((categoryName) {
              final items = allItems[categoryName]!;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    child: Text(
                      categoryName,
                      style: const TextStyle(
                        color: Colors.amber,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  ...items.map((item) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.title),
                          const SizedBox(height: 4),
                          Text(item.description),
                        ],
                      ),
                    );
                  }),
                  const Divider(),
                ],
              );
            }),
          ],
        );
      }),
    );
  }
}

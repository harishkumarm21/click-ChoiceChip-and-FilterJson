import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scroll_controller/home/home_controller.dart';
import 'package:scroll_controller/model/home_model.dart';
import 'package:scroll_to_index/scroll_to_index.dart';
import 'package:visibility_detector/visibility_detector.dart';

// Use GetView for convenience. It's a StatelessWidget that finds the controller for you.
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
            () {
          if (controller.categories.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              // Horizontal chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: controller.categories.map(( title) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ChoiceChip(
                        label: Text(title),
                        selected: controller.activeCategory.value == title,
                        onSelected: (_) {
                          controller.scrollToCategory(title);
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              // Scrollable list
              Expanded(
                child: ListView.builder(
                  controller: controller.autoScrollController,
                  itemCount: controller.categories.length,
                  itemBuilder: (context, index) {
                    final String categoryName = controller.categories[index];
                    final List<Items> items = controller.homeResponse[categoryName] ?? [];
                    return VisibilityDetector(
                      key: Key(categoryName),
                      onVisibilityChanged: (visibilityInfo) {
                        if (visibilityInfo.visibleFraction > 0.3) {
                          controller.onCategoryVisible(categoryName);
                        }
                      },
                      child: AutoScrollTag(
                        key: ValueKey(index),
                        controller: controller.autoScrollController,
                        index: index,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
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
                                    Text(item.description),
                                  ],
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
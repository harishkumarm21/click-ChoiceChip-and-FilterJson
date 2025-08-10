import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scroll_controller/model/home_model.dart';
import 'package:scroll_controller/repo/home_repository.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

class HomeController extends GetxController {
  final HomeRepository homeRepository = HomeRepository();
  late AutoScrollController autoScrollController;

  // Make ALL UI state variables reactive with .obs
  final homeResponse = <String, List<Items>>{}.obs;
  final categories = <String>[].obs;
  final activeCategory = ''.obs; // Use RxString (''.obs) or Rxn<String>() for nullable

  @override
  void onInit() {
    super.onInit();
    autoScrollController = AutoScrollController();
    loadHomeData();
  }

  @override
  void onClose() {
    autoScrollController.dispose();
    super.onClose();
  }

  Future<void> loadHomeData() async {
    final Map<String, List<Items>> response = await homeRepository.loadData();
    homeResponse.value = response; // Assign value to the .obs variable
    categories.value = homeResponse.keys.toList();
    if (categories.isNotEmpty) {
      activeCategory.value = categories.first; // Set initial active category
    }
    // No need for update() when using .obs with Obx
  }

  void scrollToCategory(String category) {
    final int index = categories.indexOf(category);
    if (index != -1) {
      autoScrollController.scrollToIndex(
        index,
        preferPosition: AutoScrollPosition.begin,
        duration: const Duration(seconds: 1),
      );
    }
  }

  void onCategoryVisible(String category) {
    if (activeCategory.value != category) {
      activeCategory.value = category;
      // No need for update()
    }
  }
}
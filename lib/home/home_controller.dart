import 'package:get/get.dart';
import 'package:scroll_controller/model/home_model.dart';
import 'package:scroll_controller/repo/home_repository.dart';

class HomeController extends GetxController {
  final HomeRepository homeRepository;
  final RxMap<String, List<Items>> homeResponse = <String, List<Items>>{}.obs;
  final RxnString selectedCategory = RxnString(); // null = show all

  HomeController({HomeRepository? repository})
      : homeRepository = repository ?? HomeRepository();

  @override
  void onInit() {
    super.onInit();
    loadHomeData();
  }

  Future<void> loadHomeData() async {
    final response = await homeRepository.loadData();
    // keep RxMap reactive
    homeResponse.assignAll(response);
  }

  void toggleCategory(String category) {
    if (selectedCategory.value == category) {
      selectedCategory.value = null; // deselect
    } else {
      selectedCategory.value = category;
    }
  }

  void clearSelection() => selectedCategory.value = null;
}

import 'package:get/get.dart';
import 'package:scroll_controller/home/home_controller.dart';
import 'package:scroll_controller/repo/home_repository.dart';

class HomeBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put(HomeRepository());
    Get.lazyPut<HomeController>(() => HomeController());

  }

}
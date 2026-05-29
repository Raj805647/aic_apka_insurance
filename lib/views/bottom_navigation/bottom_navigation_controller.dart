import 'package:base_module/base/base_controller.dart';
import 'package:get/get.dart';

class BottomNavigationController extends BaseController{
  var selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}
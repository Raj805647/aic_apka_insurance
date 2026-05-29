import 'package:base_module/base/base_controller.dart';
import 'package:get/get.dart';

class PlanDetailsController extends BaseController{
  var addOns = <String, bool>{
    "Critical Illness Cover": false,
    "Personal Accident Cover": false,
    "Maternity Cover": false,
  }.obs;

  void toggleAddOn(String title, bool value) {
    addOns[title] = value;
    addOns.refresh();
  }
}
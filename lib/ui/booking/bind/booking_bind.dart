import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class BookingBind implements Bindings {
  @override
  void dependencies() {
    Get.put(BookingController());
  }
}

class BookingController extends GetxController {
  static BookingController get to => Get.find();

  @override
  void onInit() {
    super.onInit();
  }
}
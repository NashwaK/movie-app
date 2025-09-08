import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:lilac_prjct/utilities/api_provider.dart';

class ComBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Api(), fenix: true);
    Get.put(AppSession());
    // Get.put(AppController());
  }
}

class AppSession extends GetxController {
  static AppSession get to => Get.find();
  var session = GetStorage('movie-app');
}
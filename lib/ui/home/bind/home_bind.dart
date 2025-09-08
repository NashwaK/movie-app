import 'package:flutter/foundation.dart';
import 'package:flutter_custom_utils/flutter_custom_utils.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:lilac_prjct/model/movie_model.dart';
import 'package:lilac_prjct/utilities/api_provider.dart';

class HomeBind implements Bindings {
  @override
  void dependencies() {
    Get.put(HomeController());
  }
}

class HomeController extends GetxController {
  static HomeController get to => Get.find();

  Movie?movie;

  @override
  void onInit() {
    movieLists();
    super.onInit();
  }

  Future<void> movieLists() async {
    try {
      EasyLoading.show();

      movie = await Api.to.movieListing(

        query: "avengers",
        page: 1,
      );

      EasyLoading.dismiss();
    } catch (ex) {
      EasyLoading.dismiss();
      if (kDebugMode) {
        print('Exception : $ex');
      }
    } finally {
      EasyLoading.dismiss();
      update();
    }
  }
}
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/connect.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lilac_prjct/model/movie_model.dart';
import 'package:lilac_prjct/utilities/com_binding.dart';
import 'package:lilac_prjct/utilities/session_keys.dart';

class Api extends GetConnect {
//------------------------------- oms -------------------------------
  static Api get to => Get.find();
  final error = false;
  final message = 'some error';
  var err = {'error': false, 'message': 'Network Or Other related issue'};

//------------------------------- oms -------------------------------
  @override
  void onInit() {
    super.onInit();
    httpClient.baseUrl = baseUrlCommon;
    // httpClient.addRequestModifier<dynamic>((request) {
    //   request.headers['Authorization'] =
    //   'Bearer ${AppSession.to.session.read(SessionKeys.TOKEN) ?? ' '}';
    //   return request;
    // });
  }

  Future<Movie> movieListing({
    String query = "avengers",
    int page = 1,
  }) {
    if (kDebugMode) {
      print('Fetching movies for query: $query, page: $page');
    }

    return get(
      '?apikey=YOUR_KEY&s=$query&page=$page',
    ).then((value) {
      if (kDebugMode) {
        print('Movie List Response = ${value.body}');
      }

      return Movie.fromJson(value.body ?? err);
    });
  }

}
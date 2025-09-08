import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lilac_prjct/res/colors.dart';

AppBar commonAppBar(
    String titleName,
    Color bColor
    ) {
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    automaticallyImplyLeading: false,
    scrolledUnderElevation: 0,
    titleSpacing: 0,
    leading: IconButton(
      onPressed: (){
        Get.back();
      },
      icon: Icon(Icons.arrow_back_ios),color: Colors.black,iconSize: 35,),
  );
}
import 'package:flutter/material.dart';
import 'package:flutter_custom_utils/flutter_custom_utils.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lilac_prjct/res/colors.dart';
import 'package:lilac_prjct/res/images.dart';
import 'package:lilac_prjct/res/style.dart';
import 'package:lilac_prjct/ui/booking/view/more.dart';
import 'package:lilac_prjct/utilities/common_widget.dart';

class BookingView extends StatelessWidget {
  const BookingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.asset(
                movieImage,
                width: context.cWidth,
                height: context.cHeight/3,
                fit: BoxFit.cover,
              ),
              SafeArea(
                top: true,
                left: true,
                child: IconButton(
                  onPressed: (){
                    Get.back();
                  },
                  icon: Icon(Icons.arrow_back_ios),color: Colors.black,iconSize: 35,).cPadOnly(l: 10),
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DetailsPart(),
              BookingButtonPart().cPadOnly(t: 10),
            ],
          ).cPadSymmetric(v: 10,h: 10),
        ],
      ),
    );
  }
}


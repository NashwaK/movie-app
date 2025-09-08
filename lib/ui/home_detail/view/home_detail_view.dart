import 'package:flutter/material.dart';
import 'package:flutter_custom_utils/flutter_custom_utils.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lilac_prjct/res/colors.dart';
import 'package:lilac_prjct/res/images.dart';
import 'package:lilac_prjct/res/style.dart';
import 'package:lilac_prjct/utilities/app_route.dart';

class HomeDetailView extends StatelessWidget {
  const HomeDetailView({super.key});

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
              Text(
                'Action Sundar C',
                style: customStyle(18, Colors.black, FontWeight.bold),
              ),
              Text(
                '2022',
                style: customStyle(14, Colors.black54, FontWeight.normal),
              ).cPadOnly(t: 8),
              Text(
                'Sundar C is best known for his action-comedy masala films that blend fast-paced fights, humor, and emotional drama. Movies like *Giri* and *Rendu* showcased his knack for mixing action with comic relief, often supported by Vadivelu’s performances, while *Nagaram Marupakkam* highlighted his crime-action style. In *Action* (2019), he focused on an army officer’s revenge mission with stylish stunts, though it received mixed reviews. His latest film *Gangers* (2025) presents him as an undercover cop disguised as a PT teacher who leads a quirky heist team, combining school drama with mass action and comedy. Overall, his films are designed as complete entertainers for family and mass audiences.',
                style: customStyle(14, Colors.black54, FontWeight.normal),
              ).cPadOnly(t: 8 , b: 25),
              
              GestureDetector(
                onTap: (){
                  Get.toNamed(Routes.bookingPage);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10 , horizontal: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: primaryColor
                  ),
                  child: Text('Book Now',style: customStyle(16, Colors.white, FontWeight.bold),),
                ).cToCenter,
              )
            ],
          ).cPadSymmetric(v: 10,h: 20),
        ],
      ),
    );
  }
}

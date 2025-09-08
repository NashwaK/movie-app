import 'package:flutter/material.dart';
import 'package:flutter_custom_utils/flutter_custom_utils.dart';
import 'package:lilac_prjct/res/animations.dart';
import 'package:lilac_prjct/res/images.dart';
import 'package:lottie/lottie.dart';

import 'package:flutter/material.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          padding: const EdgeInsets.all(20),
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          color: Colors.white,
          child: Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(seconds: 3),
              builder: (context, value, child) {
                return Transform.rotate(
                  angle: value * 2 * 3.1415926,
                  child: child,
                );
              },
              child: Image.asset(
                splash,
                width: MediaQuery.of(context).size.width / 2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:flutter_custom_utils/flutter_custom_utils.dart';
// import 'package:lilac_prjct/res/animations.dart';
// import 'package:lilac_prjct/res/images.dart';
// import 'package:lottie/lottie.dart';
//
// class SplashView extends StatelessWidget {
//   const SplashView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Container(
//           padding: EdgeInsets.all(20),
//           height: context.cHeight,
//           width: context.cWidth,
//           // color: Color.fromRGBO(247, 247, 247, 1.0),
//           color: Colors.white,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Image.asset(
//                 splash,
//                 width: context.cWidth/2,
//               ).cToCenter,
//               Lottie.asset(
//                 movie,
//                 width: context.cWidth,
//                 height: 300,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//

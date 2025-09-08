import 'package:flutter/material.dart';
import 'package:flutter_custom_utils/flutter_custom_utils.dart';
import 'package:lilac_prjct/res/style.dart';
import 'package:lilac_prjct/ui/home/view/more.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BuildAppBar(),
              BuildSearchBar().cPadOnly(t: 20),
              Text('New Movies',style: customStyle(14, Colors.black, FontWeight.bold),).cPadOnly(t: 15),
              NewMoviePart()
            ],
          ).cPadAll(20),
        ),
      ),
    );
  }
}

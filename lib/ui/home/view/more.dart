import 'package:flutter/material.dart';
import 'package:flutter_custom_utils/flutter_custom_utils.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:lilac_prjct/res/colors.dart';
import 'package:lilac_prjct/res/images.dart';
import 'package:lilac_prjct/res/style.dart';
import 'package:lilac_prjct/ui/home/bind/home_bind.dart';
import 'package:lilac_prjct/utilities/app_route.dart';

class BuildAppBar extends StatelessWidget {
  const BuildAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            // Replace with your actual logo image
            Image.asset(splash, height: 30),
            const SizedBox(width: 8),
            const Text(
              "MovieWala",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.person_outline, color: primaryColor),
            ),
            const SizedBox(height: 4),
            const Text("Guest", style: TextStyle(fontSize: 12)),
          ],
        ),
      ],
    );
  }
}

class BuildSearchBar extends StatelessWidget {
  const BuildSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){},
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search a your movies here",
                hintStyle: TextStyle(color: Colors.grey.shade500),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            height: 50,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.0),
              color: primaryColor,
            ),
            child: const Icon(Icons.search, color: Colors.white).cToCenter,
          ),
        ],
      ),
    );
  }
}

class NewMoviePart extends StatelessWidget {
  const NewMoviePart({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
        builder: (logic) {
          return MasonryGridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            // itemCount: 1,
            itemCount: 10,
            itemBuilder: (context, i) {
              return Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                elevation: 2,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    Get.toNamed(Routes.homeDetails);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            color: Colors.grey.shade100,
                            child: Image.asset(
                              movieImage,
                              fit: BoxFit.contain,
                              height: 100,
                              width: double.infinity,
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),
                        Text(
                          'Action Sundar C',
                          style: customStyle(14, Colors.black, FontWeight.bold),
                        ),

                        const SizedBox(height: 4),
                        Text('2022',
                          style: customStyle(12, Colors.grey, FontWeight.normal),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        }
    );
  }
}
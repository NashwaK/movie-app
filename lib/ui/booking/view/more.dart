import 'package:flutter/material.dart';
import 'package:flutter_custom_utils/flutter_custom_utils.dart';
import 'package:lilac_prjct/res/colors.dart';

import '../../../res/style.dart';

class DetailsPart extends StatelessWidget {
  const DetailsPart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.grey.shade50,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          DetailRow(
            icon: Icons.movie,
            label: "Movie",
            value: "Action Sundar C",
          ),
          SizedBox(height: 12),
          DetailRow(
            icon: Icons.person,
            label: "Director",
            value: "Sundar C",
          ),
          SizedBox(height: 12),
          DetailRow(
            icon: Icons.calendar_today,
            label: "Year",
            value: "2019",
          ),
        ],
      ),
    );
  }
}

class DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const DetailRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: primaryColor, size: 22),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            "$label :",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}


class BookingButtonPart extends StatelessWidget {
  const BookingButtonPart({super.key});

  @override
  Widget build(BuildContext context) {
    return
      GestureDetector(
        onTap: (){
          // Get.toNamed(Routes.bookingPage);
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10 , horizontal: 20),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: primaryColor
          ),
          child: Text('Book Now',style: customStyle(16, Colors.white, FontWeight.bold),),
        ).cToCenter,
      );
  }
}

import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 08),
      width: double.maxFinite,
      alignment: Alignment.center,
      child: const Text(
        "All rights reserved to Akhil kkt",
        style: TextStyle(
          fontWeight: FontWeight.w400,
          color: CustomColor.whiteSecondary,
          fontSize: 10,
        ),
      ),
    );
  }
}

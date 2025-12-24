import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';

BoxDecoration headerDecoration() {
  return BoxDecoration(
    gradient: const LinearGradient(
      colors: [Colors.transparent, CustomColor.bgLight1],
    ),
    borderRadius: BorderRadius.circular(100),
  );
}

import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';

class LogoButton extends StatelessWidget {
  const LogoButton({super.key, this.onPressed});
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: const Text(
        "Photo Share",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: CustomColor.bluePrimary,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}

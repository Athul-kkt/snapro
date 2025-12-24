import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/constents/nav_buttons.dart';

class NavButton extends StatelessWidget {
  const NavButton({super.key, required this.i, required this.onNavBarTap});

  final int i;
  final Function(int) onNavBarTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        onNavBarTap(i);
      },
      child: Text(
        navButtons[i],
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: CustomColor.whitePrimary,
        ),
      ),
    );
  }
}

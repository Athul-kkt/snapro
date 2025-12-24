import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/constents/nav_buttons.dart';
import 'package:snapro/constents/styles.dart';
import 'package:snapro/pages/home_page.dart';
import 'package:snapro/widgets/logo_button.dart';
import 'package:snapro/widgets/nav_button.dart';
import 'package:snapro/widgets/web/login_page_web.dart';

class HeaderNavbarWeb extends StatelessWidget {
  const HeaderNavbarWeb({
    super.key,
    this.onLogoTap,
    required this.onNavBarTap,
    required this.loggedin,
  });
  final VoidCallback? onLogoTap;
  final Function(int) onNavBarTap;
  final bool loggedin;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      width: double.maxFinite,
      decoration: headerDecoration(),
      child: Row(
        children: [
          LogoButton(onPressed: onLogoTap),
          const Spacer(),
          for (int i = 0; i < navButtons.length; i++)
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: NavButton(i: i, onNavBarTap: onNavBarTap),
            ),
          loggedin
              ? SizedBox(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CustomColor.bluePrimary,
                    ),
                    onPressed: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomePage(loggedin: false),
                      ),
                    ),
                    child: const Text(
                      "Logout",
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                )
              : SizedBox(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CustomColor.bluePrimary,
                    ),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPageWeb(),
                      ),
                    ),
                    child: const Text(
                      "Login",
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
          SizedBox(width: 15),
        ],
      ),
    );
  }
}

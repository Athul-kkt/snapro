import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/constents/nav_buttons.dart';
import 'package:snapro/pages/home_page.dart';
import 'package:snapro/widgets/mobile/login_page.dart';

class DrawerMobile extends StatelessWidget {
  const DrawerMobile({
    super.key,
    required this.onNavBarTap,
    this.loggedin = false,
  });
  final Function(int) onNavBarTap;
  final bool loggedin;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 200,
      backgroundColor: CustomColor.scaffoldbg,
      child: ListView(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 20, top: 20, bottom: 20),
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.close, color: CustomColor.whitePrimary),
              ),
            ),
          ),
          for (var i = 0; i < navIcons.length; i++)
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 30),
              titleTextStyle: const TextStyle(
                color: CustomColor.whitePrimary,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
              leading: Icon(navIcons[i], color: CustomColor.whitePrimary),
              title: Text(navButtons[i]),
              onTap: () {
                onNavBarTap(i);
              },
            ),
          const SizedBox(height: 15),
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
                        builder: (context) => const LoginPage(),
                      ),
                    ),
                    child: const Text(
                      "Login",
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

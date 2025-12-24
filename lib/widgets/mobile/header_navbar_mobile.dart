import 'package:flutter/material.dart';
import 'package:snapro/utils/user_provider.dart';
import 'package:snapro/widgets/mobile/login_page.dart';
import 'package:provider/provider.dart';

import '../../constents/styles.dart';
import '../logo_button.dart';

class HeaderNavbarMobile extends StatelessWidget {
  const HeaderNavbarMobile({
    super.key,
    this.onLogoTap,
    this.onMenuTap,
    this.isLoggedIn = false,
  });
  final VoidCallback? onLogoTap;
  final VoidCallback? onMenuTap;
  final bool isLoggedIn;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: const EdgeInsets.fromLTRB(40, 5, 20, 5),
      decoration: headerDecoration(),
      child: Row(
        children: [
          LogoButton(onPressed: onLogoTap),
          const Spacer(),
          // IconButton(
          //   onPressed: onMenuTap,
          //   icon: const Icon(Icons.menu),
          //   color: Colors.white,
          // ),
          // IconButton(onPressed: () {}, icon: Icon(Icons.person)),
          isLoggedIn
              ? IconButton(
                  onPressed: () {
                    Provider.of<UserProvider>(context, listen: false).signOut();
                  },
                  icon: Icon(Icons.logout),
                  color: Colors.white,
                )
              : IconButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  ),
                  icon: Icon(Icons.login),
                  color: Colors.white,
                ),

          const SizedBox(width: 15),
        ],
      ),
    );
  }
}

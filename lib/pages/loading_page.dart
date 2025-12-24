import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:snapro/constents/colors.dart';

class LoadingPage extends StatelessWidget {
  const LoadingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: CustomColor.scaffoldbg.withOpacity(0.9),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SpinKitFadingCube(color: CustomColor.bluePrimary),
          SizedBox(height: 30),
          Text(
            "Loading...",
            style: TextStyle(color: CustomColor.whiteSecondary),
          ),
        ],
      ),
    );
  }
}

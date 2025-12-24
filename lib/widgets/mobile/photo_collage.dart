import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/utils/hightlights_provider.dart';
import 'package:snapro/widgets/mobile/login_page.dart';
import 'package:provider/provider.dart';

class PhotoCollageScreen extends StatefulWidget {
  const PhotoCollageScreen({super.key});

  @override
  _PhotoCollageScreenState createState() => _PhotoCollageScreenState();
}

class _PhotoCollageScreenState extends State<PhotoCollageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //     children: [
      //       Row(
      //         mainAxisSize: MainAxisSize.min,
      //         mainAxisAlignment: MainAxisAlignment.start,
      //         children: [
      //           Image.asset(
      //             "assets/images/Logo.png",
      //             height: MediaQuery.of(context).size.height * 0.1,
      //             width: MediaQuery.of(context).size.width * 0.1,
      //           ),
      //           Text(
      //             "snapro",
      //             style: TextStyle(
      //                 color: CustomColor.textblack,
      //                 fontSize: MediaQuery.of(context).size.width * 0.03,
      //                 fontWeight: FontWeight.bold),
      //           ),
      //         ],
      //       ),
      //       TextButton(
      //         onPressed: () => Navigator.push(
      //           context,
      //           MaterialPageRoute(builder: (context) => const LoginPage()),
      //         ),
      //         child: Text("Login"),

      //         // const Icon(
      //         //   Icons.login,
      //         //   color: CustomColor.textblack,
      //         // )
      //       )
      //     ],
      //   ),
      // ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Consumer<HighlightProvider>(
          builder: (context, highlightProvider, _) {
            return GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: MediaQuery.of(context).size.width > 600
                    ? (MediaQuery.of(context).size.width / 200).toInt()
                    : 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: highlightProvider.selectedPhotos.length,
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    "https://drive.google.com/thumbnail?sz=w400-h400&id=${highlightProvider.selectedPhotos[index].split('/')[5]}",
                    fit: BoxFit.cover,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

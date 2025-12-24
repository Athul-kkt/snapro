import 'package:flutter/material.dart';

class ShowImage extends StatelessWidget {
  const ShowImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Center(
          child: Image.network(
            "https://drive.google.com/thumbnail?sz=w200-h200&id=19jkL1G0Xt9_pZGsFNpFV5V7gE0vyMnmH",
            width: MediaQuery.of(context).size.width * 0.9,
          ),
          //  Image.network(
          //     'https://drive.google.com/uc?export=view&id=19jkL1G0Xt9_pZGsFNpFV5V7gE0vyMnmH'),
        ),
      ),
    );
  }
}

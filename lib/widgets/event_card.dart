import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/model/gridItem.dart';
import 'package:snapro/pages/all_image_view.dart';
import 'package:snapro/pages/loading_page.dart';

class EventCardWidget extends StatelessWidget {
  const EventCardWidget({
    super.key,
    required this.name,
    required this.links,
    required this.isHighlight,
  });
  final String name;
  final List<String> links;
  final bool isHighlight;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Container(
        clipBehavior: Clip.antiAlias,
        height: MediaQuery.of(context).size.width < 640
            ? isHighlight
                  ? 300
                  : 150
            : 300,
        width: MediaQuery.of(context).size.width < 640
            ? isHighlight
                  ? MediaQuery.of(context).size.width * 0.8
                  : 130
            : 260,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: CustomColor.bgLight2,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // project img
            Image.network(
              "https://drive.google.com/thumbnail?sz=w400-h400&id=${links[0].split('/')[5]}",
              loadingBuilder:
                  (
                    BuildContext context,
                    Widget child,
                    ImageChunkEvent? loadingProgress,
                  ) {
                    if (loadingProgress == null) {
                      return child;
                    }
                    return SizedBox(
                      height: MediaQuery.of(context).size.width < 640
                          ? isHighlight
                                ? 300
                                : 150
                          : 300,
                      width: MediaQuery.of(context).size.width < 640
                          ? isHighlight
                                ? MediaQuery.of(context).size.width * 0.8
                                : 130
                          : 260,
                      child: const LoadingPage(),
                    );
                  },
              height: MediaQuery.of(context).size.width < 640
                  ? isHighlight
                        ? 260
                        : 120
                  : 260,
              width: MediaQuery.of(context).size.width < 640
                  ? isHighlight
                        ? MediaQuery.of(context).size.width * 0.8
                        : 130
                  : 260,
              fit: BoxFit.cover,
            ),
            Expanded(
              child: Center(
                child: Container(
                  // color: CustomColor.bgLight1,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 5,
                  ),
                  child: Text(
                    name,
                    softWrap: true,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: CustomColor.whitePrimary,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      onTap: () {
        List<GridItem> photoGridItem = links
            .map(
              (e) => GridItem(
                thublineLink:
                    "https://drive.google.com/thumbnail?sz=w800-h800&id=${e.split('/')[5]}",
                downoladLink:
                    "https://drive.google.com/uc?export=download&id=${e.split('/')[5]}",
                viewLink:
                    "https://drive.google.com/thumbnail?sz=w1080-h1080&id=${e.split('/')[5]}",
              ),
            )
            .toList();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ViewAllImages(
              foldername: name,
              gridItems: photoGridItem,
              isHighlight: isHighlight,
            ),
          ),
        );
      },
    );
  }
}

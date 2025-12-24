import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/pages/guest_home_page.dart';
import 'package:snapro/pages/loading_page.dart';
import 'package:snapro/utils/hightlights_provider.dart';
import 'package:provider/provider.dart';

class LatestEventPhotosView extends StatelessWidget {
  const LatestEventPhotosView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HighlightProvider>(
      builder: (context, highlightProvider, _) {
        return highlightProvider.highlights.isNotEmpty
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "Our Latest Event Photos",
                      style: TextStyle(
                        color: CustomColor.textblack,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  CarouselSlider(
                    options: CarouselOptions(
                      clipBehavior: Clip.antiAlias,
                      aspectRatio: 2,
                      viewportFraction: 0.5,
                      enlargeCenterPage: true,
                      scrollDirection: Axis.horizontal,
                      autoPlay: true,
                    ),
                    items: [
                      for (
                        int i = 0;
                        i < highlightProvider.highlights[0].photoLinks.length;
                        i++
                      )
                        HighlightCardWidget(
                          name: highlightProvider.highlights[0].photoLinks.keys
                              .elementAt(i),
                          links:
                              highlightProvider
                                      .highlights[0]
                                      .photoLinks[highlightProvider
                                      .highlights[0]
                                      .photoLinks
                                      .keys
                                      .elementAt(i)] ==
                                  null
                              ? []
                              : highlightProvider
                                    .highlights[0]
                                    .photoLinks[highlightProvider
                                        .highlights[0]
                                        .photoLinks
                                        .keys
                                        .elementAt(i)]!
                                    .split(','),
                        ),
                    ],
                  ),
                ],
              )
            : const LoadingPage();
      },
    );
  }
}

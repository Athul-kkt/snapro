import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/model/highlights.dart';
import 'package:snapro/widgets/event_card.dart';
import 'package:url_launcher/url_launcher.dart';

class HighlightEvents extends StatelessWidget {
  const HighlightEvents({super.key, required this.highlights});
  final List<Highlight> highlights;

  Future<void> launchInBrowser(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      width: screenWidth,
      padding: const EdgeInsets.fromLTRB(25, 20, 25, 60),
      child: Column(
        children: [
          // Work projects title
          const Text(
            "Our Latest Events Photos",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: CustomColor.whitePrimary,
            ),
          ),
          const SizedBox(height: 50),
          // Work projects cards
          highlights[0].photoLinks.keys.isEmpty
              ? const Text(
                  "Photos Will be uploaded soon....",
                  style: TextStyle(color: CustomColor.whiteSecondary),
                )
              : ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: CarouselSlider(
                    options: CarouselOptions(
                      aspectRatio: 1,
                      enlargeCenterPage: true,
                      scrollDirection: Axis.horizontal,
                      autoPlay: true,
                    ),
                    items: [
                      for (
                        int i = 0;
                        i < highlights[0].photoLinks.keys.length;
                        i++
                      )
                        EventCardWidget(
                          name: highlights[0].photoLinks.keys.elementAt(i),
                          links:
                              highlights[0].photoLinks[highlights[0]
                                      .photoLinks
                                      .keys
                                      .elementAt(i)] ==
                                  null
                              ? []
                              : highlights[0]
                                    .photoLinks[highlights[0].photoLinks.keys
                                        .elementAt(i)]!
                                    .split(','),
                          isHighlight: true,
                        ),
                    ],
                  ),
                ),
          const SizedBox(height: 80),
          const Text(
            "Our Latest Events Videos",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: CustomColor.whitePrimary,
            ),
          ),
          const SizedBox(height: 50),
          // Work projects cards
          highlights[0].videoLinks.keys.isEmpty
              ? const Text(
                  "Videos Will be uploaded soon....",
                  style: TextStyle(color: CustomColor.whiteSecondary),
                )
              : ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: CarouselSlider(
                    options: CarouselOptions(
                      aspectRatio: 1,
                      enlargeCenterPage: true,
                      scrollDirection: Axis.horizontal,
                      autoPlay: true,
                    ),
                    items: [
                      for (
                        int i = 0;
                        i < highlights[0].videoLinks.keys.length;
                        i++
                      )
                        InkWell(
                          child: Wrap(
                            spacing: 10.0,
                            runSpacing: 10.0,
                            alignment: WrapAlignment.center,
                            children: [
                              Stack(
                                alignment: AlignmentDirectional.center,
                                children: [
                                  Opacity(
                                    opacity: 0.5,
                                    child: Image.network(
                                      "https://img.youtube.com/vi/${(highlights[0].videoLinks[highlights[0].videoLinks.keys.elementAt(i)]!).split('/')[3].split('?')[0]}/maxresdefault.jpg",
                                    ),
                                  ),
                                  Chip(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12.0,
                                      horizontal: 16.0,
                                    ),
                                    backgroundColor: CustomColor.bgLight2,
                                    label: Text(
                                      highlights[0].videoLinks.keys.elementAt(
                                        i,
                                      ),
                                      style: const TextStyle(
                                        color: CustomColor.whitePrimary,
                                      ),
                                    ),
                                    avatar: Image.asset(
                                      "assets/icons/youtube.png",
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          onTap: () async {
                            launchInBrowser(
                              Uri.parse(
                                highlights[0].videoLinks[highlights[0]
                                    .videoLinks
                                    .keys
                                    .elementAt(i)]!,
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
          // Hobby projects title
          // const Text(
          //   "Hobby projects",
          //   style: TextStyle(
          //     fontSize: 24,
          //     fontWeight: FontWeight.bold,
          //     color: CustomColor.whitePrimary,
          //   ),
          // ),
          // const SizedBox(height: 50),
          // // Hobby projects cards
          // ConstrainedBox(
          //   constraints: const BoxConstraints(maxWidth: 900),
          //   child: Wrap(
          //     spacing: 25,
          //     runSpacing: 25,
          //     children: [
          //       for (int i = 0; i < hobbyProjectUtils.length; i++)
          //         EventCardWidget(
          //           project: hobbyProjectUtils[i],
          //         ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }
}

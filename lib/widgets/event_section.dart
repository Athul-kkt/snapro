import 'package:flutter/material.dart';
import 'package:snapro/model/event.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constents/colors.dart';
import 'event_card.dart';

class EventSection extends StatelessWidget {
  const EventSection({super.key, required this.event});
  final Event event;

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
            "Events Photos & Videos",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: CustomColor.whitePrimary,
            ),
          ),
          const SizedBox(height: 50),
          // Work projects cards
          // event.photoLinks.isEmpty
          //     ? const Text(
          //         "Photos Will be uploaded soon....",
          //         style: TextStyle(color: CustomColor.whiteSecondary),
          //       )
          //     : ConstrainedBox(
          //         constraints: const BoxConstraints(maxWidth: 900),
          //         child: Wrap(
          //           spacing: 25,
          //           runSpacing: 25,
          //           children: [
          //             for (int i = 0; i < event.photoLinks.keys.length; i++)
          //               EventCardWidget(
          //                 name: event.photoLinks.keys.elementAt(i),
          //                 links: event.photoLinks[
          //                             event.photoLinks.keys.elementAt(i)] ==
          //                         null
          //                     ? []
          //                     : event.photoLinks[
          //                             event.photoLinks.keys.elementAt(i)]!
          //                         .split(','),
          //                 isHighlight: false,
          //               ),
          //           ],
          //         ),
          //       ),
          // // const SizedBox(height: 80),
          // // const Text(
          // //   "Events Videos",
          // //   style: TextStyle(
          // //     fontSize: 24,
          // //     fontWeight: FontWeight.bold,
          // //     color: CustomColor.whitePrimary,
          // //   ),
          // // ),
          // const SizedBox(height: 30),
          // // Work projects cards
          // event.videoLinks.keys.isEmpty
          //     ? const Text(
          //         "Videos Will be uploaded soon....",
          //         style: TextStyle(color: CustomColor.whiteSecondary),
          //       )
          //     : ConstrainedBox(
          //         constraints: const BoxConstraints(maxWidth: 900),
          //         child: Container(
          //           color: CustomColor.scaffoldbg,
          //           child: Wrap(
          //             spacing: 25,
          //             runSpacing: 25,
          //             children: [
          //               for (int i = 0; i < event.videoLinks.keys.length; i++)
          //                 InkWell(
          //                   child: Wrap(
          //                     spacing: 10.0,
          //                     runSpacing: 10.0,
          //                     alignment: WrapAlignment.center,
          //                     children: [
          //                       Stack(
          //                         alignment: AlignmentDirectional.center,
          //                         children: [
          //                           Opacity(
          //                             opacity: 0.5,
          //                             child: (event.videoLinks[event
          //                                         .videoLinks.keys
          //                                         .elementAt(i)]!)
          //                                     .contains("shorts")
          //                                 ? ClipRRect(
          //                                     borderRadius:
          //                                         BorderRadius.circular(20),
          //                                     child: Image.network(
          //                                       "https://img.youtube.com/vi/${(event.videoLinks[event.videoLinks.keys.elementAt(i)]!).split('/')[4].split('?')[0]}/maxresdefault.jpg",
          //                                       fit: BoxFit.cover,
          //                                       height: 450,
          //                                       scale: 0.5,
          //                                     ),
          //                                   )
          //                                 : Image.network(
          //                                     "https://img.youtube.com/vi/${(event.videoLinks[event.videoLinks.keys.elementAt(i)]!).split('/')[3].split('?')[0]}/maxresdefault.jpg",
          //                                   ),
          //                           ),
          //                           Chip(
          //                             padding: const EdgeInsets.symmetric(
          //                               vertical: 12.0,
          //                               horizontal: 16.0,
          //                             ),
          //                             backgroundColor: CustomColor.bgLight2,
          //                             label: Text(
          //                               event.videoLinks.keys.elementAt(i),
          //                               style: const TextStyle(
          //                                   color: CustomColor.whitePrimary),
          //                             ),
          //                             avatar: Image.asset(
          //                                 "assets/icons/youtube.png"),
          //                           ),
          //                         ],
          //                       ),
          //                     ],
          //                   ),
          //                   onTap: () async {
          //                     launchInBrowser(Uri.parse(event.videoLinks[
          //                         event.videoLinks.keys.elementAt(i)]!));
          //                   },
          //                 ),
          //             ],
          //           ),
          //         ),
          //       ),
          const SizedBox(height: 50),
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

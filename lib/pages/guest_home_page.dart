import 'package:flutter/material.dart';
import 'package:flutter_slider_drawer/flutter_slider_drawer.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:googleapis/drive/v2.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/model/drive_item.dart';
import 'package:snapro/model/gridItem.dart';
import 'package:snapro/pages/all_image_view.dart';
import 'package:snapro/pages/drive_data_fetch.dart';
import 'package:snapro/pages/landing_page.dart';
import 'package:snapro/pages/view_single_image.dart';
import 'package:snapro/utils/event_provider.dart';
import 'package:snapro/utils/folder_content_provider.dart';
import 'package:snapro/widgets/contact_section.dart';
import 'package:snapro/widgets/latest_event_photos_view.dart';
import 'package:snapro/widgets/mobile/login_page.dart';
import 'package:snapro/widgets/mobile/signup_page.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class GuestHomePage extends StatelessWidget {
  const GuestHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    GlobalKey eventkey = GlobalKey();

    void scrollToSection() {
      final key = eventkey;
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }

    Future<void> _launchInBrowser(Uri url) async {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        throw Exception('Could not launch $url');
      }
    }

    final scrollController = ScrollController();
    TextEditingController nameController = TextEditingController();
    TextEditingController mobileController = TextEditingController();
    TextEditingController eventnameController = TextEditingController();
    TextEditingController eventdateController = TextEditingController();
    // bool isLoading = false;
    GlobalKey<SliderDrawerState> drawerKey = GlobalKey<SliderDrawerState>();

    void loading(bool value) {}

    return Consumer<EventProvider>(
      builder: (context, eventProvider, _) {
        if (eventProvider != null) {
          eventProvider.events.isNotEmpty ? scrollToSection() : 1 == 1;
        }
        return SafeArea(
          child: Scaffold(
            body: SliderDrawer(
              isDraggable: false,
              key: drawerKey,
              animationDuration: 500,
              slideDirection: SlideDirection.RIGHT_TO_LEFT,
              slider: CustomDrawer(drawerKey: drawerKey),
              appBar: HomeAppBar(drawerKey: drawerKey),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    children: [
                      const LandingPage(),

                      // SearchWidget(),
                      const LatestEventPhotosView(),

                      ViewEventGridView(key: eventkey),
                      const SocialMedia(),
                      ContactSection(
                        eventdateController: eventdateController,
                        eventnameController: eventnameController,
                        mobileController: mobileController,
                        nameController: nameController,
                        onloading: loading,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            floatingActionButton: FloatingActionButton.small(
              backgroundColor: CustomColor.whitePrimary,
              child: const Icon(FontAwesomeIcons.whatsapp, color: Colors.green),
              onPressed: () {
                _launchInBrowser(Uri.parse("https://wa.me/+919447663142"));
              },
            ),
          ),
        );
      },
    );
  }
}

class SocialMedia extends StatelessWidget {
  const SocialMedia({super.key});

  Future<void> launchInBrowser(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return Container(
      width: screenSize.width,
      padding: const EdgeInsets.fromLTRB(25, 20, 25, 60),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Follow us on",
              style: TextStyle(
                color: CustomColor.textblack,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  child: Column(
                    children: [
                      ClipRRect(
                        child: Image.asset(
                          "assets/icons/instagramColor.png",
                          height: screenSize.height * 0.1,
                          width: screenSize.width * 0.15,
                        ),
                      ),
                      const Text(
                        "Instagram",
                        style: TextStyle(color: CustomColor.textblack),
                      ),
                    ],
                  ),
                  onTap: () async {
                    launchInBrowser(
                      Uri.parse("https://www.instagram.com/akhil_kkt"),
                    );
                  },
                ),
                InkWell(
                  child: Column(
                    children: [
                      ClipRRect(
                        child: Image.asset(
                          "assets/icons/facebookColor.png",
                          height: screenSize.height * 0.1,
                          width: screenSize.width * 0.2,
                        ),
                      ),
                      const Text(
                        "Facebook",
                        style: TextStyle(color: CustomColor.textblack),
                      ),
                    ],
                  ),
                  onTap: () async {
                    launchInBrowser(
                      Uri.parse("https://www.facebook.com/akhil_kkt"),
                    );
                  },
                ),
                InkWell(
                  child: Column(
                    children: [
                      ClipRRect(
                        child: Image.asset(
                          "assets/icons/youtube.png",
                          height: screenSize.height * 0.1,
                          width: screenSize.width * 0.2,
                        ),
                      ),
                      const Text(
                        "Youtube",
                        style: TextStyle(color: CustomColor.textblack),
                      ),
                    ],
                  ),
                  onTap: () async {
                    launchInBrowser(
                      Uri.parse(
                        "https://youtube.com/@akhilkkt?si=faXNx7qodnztWlYm",
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ViewEventGridView extends StatelessWidget {
  const ViewEventGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<EventProvider>(
      builder: (context, eventProvider, _) {
        return Consumer<FolderContentProvider>(
          builder: (context, folderContentProvider, _) {
            return eventProvider.events.isNotEmpty
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30),
                      const Text(
                        "Event Data",
                        style: TextStyle(
                          color: CustomColor.textblack,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      eventProvider.events[0].photoLinks!.isNotEmpty
                          ? ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 900),
                              child: GridView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount:
                                    eventProvider.events[0].photoLinks!.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount:
                                          (MediaQuery.of(context).size.width /
                                                  350)
                                              .ceil(), // Number of columns
                                      crossAxisSpacing:
                                          10.0, // Spacing between columns
                                      mainAxisSpacing:
                                          10.0, // Spacing between rows
                                    ),
                                itemBuilder: (context, index) {
                                  String eventName = eventProvider
                                      .events[0]
                                      .photoLinks!
                                      .keys
                                      .elementAt(index);
                                  List<String> photoLinks = eventProvider
                                      .events[0]
                                      .photoLinks![eventProvider
                                          .events[0]
                                          .photoLinks!
                                          .keys
                                          .elementAt(index)]!
                                      .split(',');
                                  return GridViewEventCard(
                                    eventName: eventName,
                                    photoLinks: photoLinks,
                                  );
                                },
                              ),
                            )
                          : ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 900),
                              child: GridView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: folderContentProvider.folderContents
                                    .where((e) => e.isFolder)
                                    .toList()
                                    .length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount:
                                          (MediaQuery.of(context).size.width /
                                                  350)
                                              .ceil(), // Number of columns
                                      crossAxisSpacing:
                                          10.0, // Spacing between columns
                                      mainAxisSpacing:
                                          10.0, // Spacing between rows
                                    ),
                                itemBuilder: (context, index) {
                                  return GridViewEventCardFolder(
                                    event: folderContentProvider
                                        .folderContents[index],
                                  );
                                },
                              ),
                            ),
                    ],
                  )
                : const SizedBox();
          },
        );
      },
    );
  }
}

class GridViewEventCard extends StatelessWidget {
  const GridViewEventCard({
    super.key,
    required this.eventName,
    required this.photoLinks,
  });

  final String eventName;
  final List<String> photoLinks;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: GridTile(
          footer: GridTileBar(
            title: Text(
              "$eventName (${photoLinks.length})",
              softWrap: true,
              overflow: TextOverflow.visible,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: CustomColor.whitePrimary,
              ),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: Image.network(
              "https://drive.google.com/thumbnail?sz=w800-h800&id=${photoLinks[0].split('/')[5]}",
              // loadingBuilder: (BuildContext context, Widget child,
              //     ImageChunkEvent? loadingProgress) {
              //   if (loadingProgress == null) {
              //     return child;
              //   }
              //   return const LoadingPage();
              // },
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
      onTap: () {
        List<GridItem> photoGridItem = photoLinks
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
              foldername: eventName,
              gridItems: photoGridItem,
              isHighlight: false,
            ),
          ),
        );
      },
    );
  }
}

class FolderContentPage extends StatelessWidget {
  const FolderContentPage({
    super.key,
    required this.items,
    required this.folderName,
  });
  final List<DriveItem> items;
  final String folderName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(folderName)),
      body: GridView.builder(
        itemCount: items.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: (MediaQuery.of(context).size.width / 350)
              .ceil(), // Number of columns
          crossAxisSpacing: 10.0, // Spacing between columns
          mainAxisSpacing: 10.0, // Spacing between rows
        ),
        itemBuilder: (context, index) {
          final item = items[index];
          return GridViewEventCard(eventName: item.name, photoLinks: []);
        },
      ),
    );
  }
}

class GridViewEventCardFolder extends StatelessWidget {
  const GridViewEventCardFolder({super.key, required this.event});

  final DriveItem event;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: GridTile(
          footer: GridTileBar(
            title: Center(
              child: Text(
                event.name,
                softWrap: true,
                overflow: TextOverflow.visible,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: CustomColor.textblack,
                ),
              ),
            ),
          ),
          child: event.isImage || event.isVideo
              ? event.isVideo
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12.0),
                        child: Image.network(
                          "https://drive.google.com/thumbnail?id=${event.id}&sz=w800-h800",
                          // loadingBuilder: (BuildContext context, Widget child,
                          //     ImageChunkEvent? loadingProgress) {
                          //   if (loadingProgress == null) {
                          //     return child;
                          //   }
                          //   return const LoadingPage();
                          // },
                          fit: BoxFit.cover,
                        ),
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(12.0),
                        child: Image.network(
                          "https://drive.google.com/thumbnail?sz=w800-h800&id=${event.id}",
                          // loadingBuilder: (BuildContext context, Widget child,
                          //     ImageChunkEvent? loadingProgress) {
                          //   if (loadingProgress == null) {
                          //     return child;
                          //   }
                          //   return const LoadingPage();
                          // },
                          fit: BoxFit.cover,
                        ),
                      )
              : event.isFolder
              ? const Icon(
                  Icons.folder,
                  size: 100,
                  color: CustomColor.textblack,
                )
              : const Icon(
                  Icons.image_not_supported_outlined,
                  size: 100,
                  color: CustomColor.textblack,
                ),
        ),
      ),
      onTap: () async {
        if (event.isFolder) {
          List<DriveItem> folderContents = await fetchDriveContents(event.id);
          List<DriveItem> imageContents = folderContents
              .where((item) => item.isImage)
              .toList();
          if (imageContents.length == folderContents.length) {
            imageContents.sort((a, b) => a.name.compareTo(b.name));
            List<GridItem> photoGridItem = imageContents
                .map(
                  (e) => GridItem(
                    thublineLink:
                        "https://drive.google.com/thumbnail?sz=w800-h800&id=${e.id}",
                    downoladLink:
                        "https://drive.google.com/uc?export=download&id=${e.id}",
                    viewLink:
                        "https://drive.google.com/thumbnail?sz=w1080-h1080&id=${e.id}",
                  ),
                )
                .toList();
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ViewAllImages(
                  foldername: event.name,
                  gridItems: photoGridItem,
                  isHighlight: false,
                ),
              ),
            );
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FolderContentPage(
                  folderName: event.name,
                  items: folderContents,
                ),
              ),
            );
          }
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ViewSingleImage(
                index: 0,
                gridItems: [
                  GridItem(
                    thublineLink:
                        "https://drive.google.com/thumbnail?sz=w800-h800&id=${event.id}",
                    downoladLink:
                        "https://drive.google.com/uc?export=download&id=${event.id}",
                    viewLink:
                        "https://drive.google.com/thumbnail?sz=w1080-h1080&id=${event.id}",
                  ),
                ],
                download: (url) => download(url),
                isHighlight: false,
              ),
            ),
          );
        }

        // List<GridItem> photoGridItem = photoLinks
        //     .map((e) => GridItem(
        //         thublineLink:
        //             "https://drive.google.com/thumbnail?sz=w800-h800&id=${e.split('/')[5]}",
        //         downoladLink:
        //             "https://drive.google.com/uc?export=download&id=${e.split('/')[5]}",
        //         viewLink:
        //             "https://drive.google.com/thumbnail?sz=w1080-h1080&id=${e.split('/')[5]}"))
        //     .toList();
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //       builder: (context) => ViewAllImages(
        //             foldername: eventName,
        //             gridItems: photoGridItem,
        //             isHighlight: false,
        //           )),
        // );
      },
    );
  }
}

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 30,
        child: TextFormField(
          decoration: InputDecoration(
            label: const Row(
              children: [
                Icon(Icons.search, color: CustomColor.bluePrimary),
                Text("Search"),
              ],
            ),
            fillColor: CustomColor.whitePrimary,
            filled: true,
            isDense: true,
            // contentPadding: const EdgeInsets.symmetric(
            //     vertical: 15.0, horizontal: 20.0),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20.0),
              borderSide: const BorderSide(
                color: CustomColor.blueButton,
                width: 2.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: const BorderSide(
                color: CustomColor.textblack,
                width: 2.0,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// class EventCardWidget extends StatelessWidget {
//   const EventCardWidget({
//     super.key,
//     required this.name,
//     required this.links,
//   });
//   final String name;
//   final List<String> links;

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           // mainAxisSize: MainAxisSize.min,
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(16),
//               child: Stack(
//                 alignment: Alignment.center,
//                 children: [
//                   Image.network(
//                     "https://drive.google.com/thumbnail?sz=w400-h400&id=${links[0].split('/')[5]}",
//                     loadingBuilder: (BuildContext context, Widget child,
//                         ImageChunkEvent? loadingProgress) {
//                       if (loadingProgress == null) {
//                         return child;
//                       }
//                       return const SizedBox(
//                         // height: 100,
//                         // width: 180,
//                         child: SpinKitFadingCube(
//                           size: 20,
//                           color: CustomColor.bluePrimary,
//                         ),
//                       );
//                     },
//                     height: 160,
//                     width: 180,
//                     fit: BoxFit.cover,
//                   ),
//                   Container(
//                     height: 160,
//                     width: 180,
//                     color: Colors.black.withOpacity(0.5), // Adjust opacity here
//                   ),
//                   Positioned.fill(
//                     child: Center(
//                       child: Container(
//                         // color: CustomColor.bgLight1,
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 5,
//                           vertical: 5,
//                         ),
//                         child: Text(
//                           name,
//                           softWrap: true,
//                           style: const TextStyle(
//                             fontWeight: FontWeight.w600,
//                             color: CustomColor.whitePrimary,
//                           ),
//                         ),
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//             Container(
//               // color: CustomColor.bgLight1,
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 5,
//                 vertical: 5,
//               ),
//               child: Text(
//                 "${links.length} Photos",
//                 softWrap: true,
//                 style: const TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                   color: CustomColor.hintDark,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       onTap: () {
//         List<GridItem> photoGridItem = links
//             .map((e) => GridItem(
//                 thublineLink:
//                     "https://drive.google.com/thumbnail?sz=w800-h800&id=${e.split('/')[5]}",
//                 downoladLink:
//                     "https://drive.google.com/uc?export=download&id=${e.split('/')[5]}",
//                 viewLink:
//                     "https://drive.google.com/thumbnail?sz=w1080-h1080&id=${e.split('/')[5]}"))
//             .toList();
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//               builder: (context) => ViewAllImages(
//                     foldername: name,
//                     gridItems: photoGridItem,
//                     isHighlight: false,
//                   )),
//         );
//       },
//     );
//   }
// }

class HighlightCardWidget extends StatelessWidget {
  const HighlightCardWidget({
    super.key,
    required this.name,
    required this.links,
  });
  final String name;
  final List<String> links;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // project img
            Opacity(
              opacity: 1,
              child: Image.network(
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
                      return const SizedBox(
                        height: 100,
                        width: 180,
                        child: SpinKitFadingCube(
                          size: 20,
                          color: CustomColor.bluePrimary,
                        ),
                      );
                    },
                height: 300,
                width: 200,
                fit: BoxFit.cover,
              ),
            ),
            Center(
              child: Container(
                // color: CustomColor.bgLight1,
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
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
              isHighlight: true,
            ),
          ),
        );
      },
    );
  }
}

class CustomDrawer extends StatelessWidget {
  final GlobalKey<SliderDrawerState> drawerKey;

  CustomDrawer({super.key, required this.drawerKey});

  /// Icons
  List<IconData> icons = [
    Icons.home,
    Icons.arrow_right_rounded,
    Icons.person_add,
    Icons.settings,
  ];

  /// Texts
  List<String> texts = ["Home", "Login", "Create Account", "Settings"];

  @override
  Widget build(BuildContext context) {
    var textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 90),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff4568dc), Color(0xffb06ab3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // const CircleAvatar(
            //   radius: 50,
            //   // backgroundImage: AssetImage('assets/img/1.png'),
            // ),
            // const SizedBox(
            //   height: 8,
            // ),
            // Text("Akhil", style: textTheme.headlineMedium),
            // Text("Photographer", style: textTheme.headlineSmall),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 30, horizontal: 10),
              width: double.infinity,
              height: 600,
              child: ListView.builder(
                itemCount: icons.length,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (ctx, i) {
                  return InkWell(
                    // ignore: avoid_print
                    onTap: () {
                      if (i == 0) {
                        // controller.reverse();
                        drawerKey.currentState!.closeSlider();
                      } else if (i == 1) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        );
                      } else if (i == 2) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupPage(),
                          ),
                        );
                      }
                    },
                    child: Container(
                      margin: const EdgeInsets.all(5),
                      child: ListTile(
                        leading: Icon(icons[i], color: Colors.white, size: 30),
                        title: Text(
                          texts[i],
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeAppBar extends StatefulWidget {
  final GlobalKey<SliderDrawerState> drawerKey;

  const HomeAppBar({super.key, required this.drawerKey});

  @override
  State<HomeAppBar> createState() => _HomeAppBarState();
}

class _HomeAppBarState extends State<HomeAppBar>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  bool isDrawerOpen = false;
  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  /// toggle for drawer and icon aniamtion
  void toggle() {
    setState(() {
      isDrawerOpen = !isDrawerOpen;
      if (isDrawerOpen) {
        controller.forward();
        widget.drawerKey.currentState!.openSlider();
      } else {
        controller.reverse();
        widget.drawerKey.currentState!.closeSlider();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset(
                "assets/images/Logo.png",
                height: MediaQuery.of(context).size.height * 0.05,
                width: MediaQuery.of(context).size.width * 0.1,
              ),
              SizedBox(width: 10),
              Image.asset(
                "assets/images/name.png",
                height: MediaQuery.of(context).size.height * 0.05,
                width: MediaQuery.of(context).size.width * 0.2,
              ),
              // Text(
              //   "snapro",
              //   style: TextStyle(
              //     color: CustomColor.textblack,
              //     fontSize: MediaQuery.of(context).size.width * 0.03,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: IconButton(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              icon: AnimatedIcon(
                icon: AnimatedIcons.menu_close,
                progress: controller,
                size: 20,
              ),
              onPressed: toggle,
            ),
          ),
        ],
      ),
    );
  }
}

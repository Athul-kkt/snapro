import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/constents/size.dart';
import 'package:snapro/model/gridItem.dart';
import 'package:snapro/pages/all_image_view.dart';
import 'package:snapro/pages/landing_page.dart';
import 'package:snapro/pages/loading_page.dart';
import 'package:snapro/utils/cart_provider.dart';
import 'package:snapro/utils/event_provider.dart';
import 'package:snapro/utils/hightlights_provider.dart';
import 'package:snapro/utils/user_provider.dart';
import 'package:snapro/widgets/contact_section.dart';
import 'package:snapro/widgets/latest_event_photos_view.dart';
import 'package:snapro/widgets/mobile/drawer_mobile.dart';
import 'package:snapro/widgets/mobile/login_page.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class UserHomePage extends StatefulWidget {
  const UserHomePage({super.key});

  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  // Detect platform and adjust layout
  bool get isMobile => MediaQuery.of(context).size.width < 600;

  void _onItemTapped(int index) {
    if (index == 3) {
      _launchInBrowser(Uri.parse("https://wa.me/+919447663142"));
    } else {
      setState(() {
        _selectedIndex = index;
        _pageController.jumpToPage(index);
      });
    }
  }

  GlobalKey eventkey = GlobalKey();

  void scrollToSection(int i) {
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
  bool isLoading = false;
  List<GridItem> cartItems = [];
  void loading(bool value) {}
  final _scaffolKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Consumer<EventProvider>(
      builder: (context, eventProvider, _) {
        return Consumer<CartProvider>(
          builder: (context, cartProvider, _) {
            cartItems.clear();
            for (var item in cartProvider.cart) {
              cartItems.add(
                GridItem(
                  thublineLink:
                      "https://drive.google.com/thumbnail?sz=w800-h800&id=$item",
                  downoladLink:
                      "https://drive.google.com/uc?export=download&id=$item",
                  viewLink:
                      "https://drive.google.com/thumbnail?sz=w1080-h1080&id=$item",
                ),
              );
            }
            return SafeArea(
              child: Scaffold(
                appBar: AppBar(
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Image.asset(
                            "assets/images/Logo.png",
                            height: MediaQuery.of(context).size.height * 0.1,
                            width: MediaQuery.of(context).size.width * 0.1,
                          ),
                          Text(
                            "snapro",
                            style: TextStyle(
                              color: CustomColor.textblack,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.03,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () {
                          Provider.of<UserProvider>(
                            context,
                            listen: false,
                          ).signOut();
                          Provider.of<EventProvider>(
                            context,
                            listen: false,
                          ).clear();
                        },
                        icon: const Icon(
                          Icons.logout,
                          color: CustomColor.textblack,
                        ),
                      ),
                    ],
                  ),
                ),
                // endDrawer: MediaQuery.of(context).size.width >= minWidthDesktop
                //     ? null
                //     : DrawerMobile(
                //         loggedin: true,
                //         onNavBarTap: (int i) {
                //           _scaffolKey.currentState!.closeEndDrawer();
                //           scrollToSection(i);
                //         }),
                body: Column(
                  children: [
                    if (!isMobile) buildNavigationRail(), // For desktop and web
                    Expanded(
                      child: PageView(
                        controller: _pageController,
                        onPageChanged: (index) {
                          setState(() => _selectedIndex = index);
                        },
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SingleChildScrollView(
                              controller: scrollController,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // SearchWidget(),
                                  Text(
                                    getAppBarTitle(_selectedIndex),
                                    style: TextStyle(
                                      color: CustomColor.textblack,
                                      fontSize:
                                          MediaQuery.of(context).size.width *
                                          0.03,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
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
                          ViewAllImages(
                            gridItems: cartItems,
                            foldername: "Album",
                            isHighlight: false,
                          ),
                          Center(
                            child: Image.asset(
                              "assets/images/store.JPG",
                              fit: BoxFit.cover,
                            ),
                          ),
                          Center(
                            child: ElevatedButton(
                              //  backgroundColor: CustomColor.whitePrimary,
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    FontAwesomeIcons.whatsapp,
                                    color: Colors.green,
                                  ),
                                  Text("Whatsapp"),
                                ],
                              ),
                              onPressed: () {
                                _launchInBrowser(
                                  Uri.parse("https://wa.me/+919447663142"),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // floatingActionButton: FloatingActionButton.small(
                //   backgroundColor: CustomColor.whitePrimary,
                //   child: const Icon(
                //     FontAwesomeIcons.whatsapp,
                //     color: Colors.green,
                //   ),
                //   onPressed: () {
                //     _launchInBrowser(Uri.parse("https://wa.me/+919447663142"));
                //   },
                // ),
                bottomNavigationBar: isMobile ? buildBottomNavBar() : null,
              ),
            );
          },
        );
      },
    );
  }

  String getAppBarTitle(int index) {
    switch (index) {
      case 0:
        return 'Home';
      case 1:
        return 'Album';
      case 2:
        return 'Store';
      case 3:
        return 'Chat';
      default:
        return 'Home';
    }
  }

  // BottomNavigationBar for Mobile
  Consumer<CartProvider> buildBottomNavBar() {
    return Consumer<CartProvider>(
      builder: (context, cartState, _) {
        return BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          showUnselectedLabels: true,
          selectedItemColor: CustomColor.bluePrimary,
          showSelectedLabels: true,
          selectedLabelStyle: const TextStyle(color: CustomColor.bluePrimary),
          unselectedFontSize: 8,
          selectedFontSize: 10,
          unselectedItemColor: CustomColor.hintDark,
          unselectedLabelStyle: const TextStyle(color: CustomColor.hintDark),
          iconSize: 18,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Badge(
                alignment: Alignment.topRight,
                label: Text("${cartState.cart.length}"),
                child: const Icon(FontAwesomeIcons.photoFilm),
              ),
              label: 'Album',
            ),
            const BottomNavigationBarItem(
              icon: Icon(FontAwesomeIcons.store),
              label: 'Store',
            ),
            const BottomNavigationBarItem(
              icon: Icon(FontAwesomeIcons.whatsapp),
              label: 'Chat',
            ),
          ],
        );
      },
    );
  }

  // NavigationRail for Web/Desktop
  Consumer<CartProvider> buildNavigationRail() {
    return Consumer<CartProvider>(
      builder: (context, cartState, _) {
        return NavigationRail(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _onItemTapped,
          labelType: NavigationRailLabelType.selected,
          destinations: [
            const NavigationRailDestination(
              icon: const Icon(Icons.home),
              label: Text('Home'),
            ),
            NavigationRailDestination(
              icon: Badge(
                alignment: Alignment.topRight,
                label: Text("${cartState.cart.length}"),
                child: const Icon(Icons.shopping_cart),
              ),
              label: const Text('Album'),
            ),
            const NavigationRailDestination(
              icon: Icon(FontAwesomeIcons.store),
              label: Text('Store'),
            ),
            const NavigationRailDestination(
              icon: Icon(Icons.person),
              label: Text('Chat'),
            ),
          ],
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
        return eventProvider.events.isNotEmpty
            // ignore: prefer_const_constructors
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  SizedBox(height: 30),
                  Text(
                    "Event Photos",
                    style: TextStyle(
                      color: CustomColor.textblack,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20),
                  // ConstrainedBox(
                  //   constraints: const BoxConstraints(maxWidth: 900),
                  //   child: GridView.builder(
                  //     physics: const NeverScrollableScrollPhysics(),
                  //     shrinkWrap: true,
                  //     itemCount: eventProvider.events[0].photoLinks.length,
                  //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  //       crossAxisCount: (MediaQuery.of(context).size.width / 350)
                  //           .ceil(), // Number of columns
                  //       crossAxisSpacing: 10.0, // Spacing between columns
                  //       mainAxisSpacing: 10.0, // Spacing between rows
                  //     ),
                  //     itemBuilder: (context, index) {
                  //       String eventName = eventProvider.events[0].photoLinks.keys
                  //           .elementAt(index);
                  //       List<String> photoLinks = eventProvider
                  //           .events[0]
                  //           .photoLinks[eventProvider.events[0].photoLinks.keys
                  //               .elementAt(index)]!
                  //           .split(',');
                  //       return GridViewEventCard(
                  //           eventName: eventName, photoLinks: photoLinks);
                  //     },
                  //   ),
                  // ),
                ],
              )
            : const SizedBox();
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
              loadingBuilder:
                  (
                    BuildContext context,
                    Widget child,
                    ImageChunkEvent? loadingProgress,
                  ) {
                    if (loadingProgress == null) {
                      return child;
                    }
                    return const LoadingPage();
                  },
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
              opacity: 0.7,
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
                height: 100,
                width: 180,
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

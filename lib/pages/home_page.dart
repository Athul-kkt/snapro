import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/constents/size.dart';
import 'package:snapro/pages/loading_page.dart';
import 'package:snapro/services/database_service.dart';
import 'package:snapro/utils/event_provider.dart';
import 'package:snapro/utils/folder_content_provider.dart';
import 'package:snapro/utils/hightlights_provider.dart';
import 'package:snapro/widgets/contact_section.dart';
import 'package:snapro/widgets/footer.dart';
import 'package:snapro/widgets/mobile/drawer_mobile.dart';
import 'package:snapro/widgets/mobile/header_navbar_mobile.dart';
import 'package:snapro/widgets/mobile/main_first_mobile.dart';
import 'package:snapro/widgets/mobile/social_media_follow_mobile.dart';
import 'package:snapro/widgets/event_section.dart';
import 'package:snapro/widgets/web/header_navbar_web.dart';
import 'package:snapro/widgets/web/main_first_web.dart';
import 'package:snapro/widgets/highlight_events_view.dart';
import 'package:snapro/widgets/web/social_media_follow_web.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.loggedin,
    this.userLoggedin = false,
  });
  final bool loggedin;
  final bool? userLoggedin;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scaffolKey = GlobalKey<ScaffoldState>();
  final scrollController = ScrollController();
  final List<GlobalKey> navKeys = List.generate(3, (i) => GlobalKey());
  final GlobalKey eventspage = GlobalKey();
  bool isLoading = false;
  final TextEditingController _eventIdController = TextEditingController();

  void scrollToSection(int navIndex) {
    final key = navKeys[navIndex];
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void loading(bool value) {
    setState(() {
      isLoading = value;
    });
  }

  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  preloadEvent() async {
    String? eventid = FirebaseAuth.instance.currentUser!.displayName;
    if (widget.loggedin && eventid != null && widget.userLoggedin!) {
      EventProvider eventProvider = Provider.of<EventProvider>(
        context,
        listen: false,
      );
      await DatabaseService(
        eventProvider,
        Provider.of<FolderContentProvider>(context, listen: false),
      ).getEventById(FirebaseAuth.instance.currentUser!.displayName!);
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    widget.loggedin ? preloadEvent() : null;
    super.initState();
  }

  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController eventnameController = TextEditingController();
  TextEditingController eventdateController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return LayoutBuilder(
      builder: (context, constraints) {
        return Consumer<EventProvider>(
          builder: (context, provider, _) {
            return Consumer<HighlightProvider>(
              builder: (context, highlightProvider, _) {
                return Scaffold(
                  key: _scaffolKey,
                  backgroundColor: CustomColor.scaffoldbg,
                  endDrawer: constraints.maxWidth >= minWidthDesktop
                      ? null
                      : DrawerMobile(
                          loggedin: widget.loggedin,
                          onNavBarTap: (int i) {
                            _scaffolKey.currentState!.closeEndDrawer();
                            scrollToSection(i);
                          },
                        ),
                  body: Stack(
                    children: [
                      SingleChildScrollView(
                        controller: scrollController,
                        scrollDirection: Axis.vertical,
                        child: Column(
                          children: [
                            constraints.maxWidth >= minWidthDesktop
                                ? HeaderNavbarWeb(
                                    loggedin: widget.loggedin,
                                    onNavBarTap: (i) => scrollToSection(i),
                                  )
                                : HeaderNavbarMobile(
                                    isLoggedIn: widget.loggedin,
                                    onMenuTap: () {
                                      _scaffolKey.currentState!.openEndDrawer();
                                    },
                                  ),
                            SizedBox(key: navKeys[0]),
                            constraints.maxWidth >= minWidthDesktop
                                ? MainFIrstScreenWeb(
                                    screenSize: screenSize,
                                    onContactButtonTap: (i) =>
                                        scrollToSection(i),
                                    adminLoggedin: widget.loggedin,
                                    onloading: (value) => loading(value),
                                    eventIdController: _eventIdController,
                                  )
                                : MainFirstScreenMobile(
                                    screenSize: screenSize,
                                    onContactButtonTap: (i) =>
                                        scrollToSection(i),
                                    adminLoggedin: widget.loggedin,
                                    onloading: (value) => loading(value),
                                    eventIdController: _eventIdController,
                                  ),
                            // const PackagesPage(),
                            SizedBox(key: navKeys[1]),
                            highlightProvider.highlights.isEmpty
                                ? const SizedBox()
                                : HighlightEvents(
                                    highlights: highlightProvider.highlights,
                                  ),
                            constraints.maxWidth >= minWidthDesktop
                                ? SocialMediaScreenWeb(screenSize: screenSize)
                                : SocialMediaScreenMobile(
                                    screenSize: screenSize,
                                  ),
                            const SizedBox(height: 30),

                            provider.events.isEmpty
                                ? const SizedBox()
                                : EventSection(
                                    key: eventspage,
                                    event: provider.events[0],
                                  ),
                            // Text(
                            //   provider.events.length.toString(),
                            //   style: TextStyle(color: Colors.white),
                            // ),
                            const SizedBox(height: 30),
                            ContactSection(
                              key: navKeys[2],
                              nameController: nameController,
                              eventdateController: eventdateController,
                              eventnameController: eventnameController,
                              mobileController: mobileController,
                              onloading: (value) => loading(value),
                            ),
                            const SizedBox(height: 30),
                            const Footer(),
                          ],
                        ),
                      ),
                      isLoading ? const LoadingPage() : const SizedBox(),
                    ],
                  ),
                  floatingActionButton: FloatingActionButton(
                    child: const Icon(
                      FontAwesomeIcons.whatsapp,
                      color: Colors.green,
                    ),
                    onPressed: () {
                      _launchInBrowser(
                        Uri.parse("https://wa.me/+919447663142"),
                      );
                    },
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}

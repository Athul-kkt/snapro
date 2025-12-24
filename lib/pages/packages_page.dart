import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/model/package.dart';
import 'package:snapro/pages/loading_page.dart';
import 'package:snapro/widgets/contact_section.dart';
import 'package:url_launcher/url_launcher.dart';

class PackagesPage extends StatelessWidget {
  const PackagesPage({super.key});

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
            "Our Packages",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: CustomColor.whitePrimary,
            ),
          ),
          const SizedBox(height: 50),
          // Work projects cards
          packages.isEmpty
              ? const Text(
                  "package Will be uploaded soon....",
                  style: TextStyle(color: CustomColor.whiteSecondary),
                )
              : ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: CarouselSlider(
                    options: CarouselOptions(
                      aspectRatio: 1.5,
                      enlargeCenterPage: true,
                      scrollDirection: Axis.horizontal,
                      autoPlay: true,
                    ),
                    items: [
                      for (int i = 0; i < packages.length; i++)
                        InkWell(
                          child: Stack(
                            children: [
                              Image.network(
                                "https://drive.google.com/thumbnail?sz=w400-h400&id=${packages[i].mainImageUrl.split('/')[5]}",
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
                                        // height: 150,
                                        width: 350,
                                        child: LoadingPage(),
                                      );
                                    },
                                // height: 120,
                                width: 350,
                                fit: BoxFit.cover,
                              ),
                              Positioned(
                                bottom: 0.0,
                                left: 0.0,
                                right: 0.0,
                                child: Container(
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color.fromARGB(200, 0, 0, 0),
                                        Color.fromARGB(0, 0, 0, 0),
                                      ],
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                    ),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10.0,
                                    horizontal: 20.0,
                                  ),
                                  child: Text(
                                    packages[i].eventName,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20.0,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BookingScreen(
                                  package: packages[i],
                                  selectedAmenities: const [],
                                  selectedFacilities: const [],
                                ),
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
        ],
      ),
    );
  }
}

class BookingScreen extends StatelessWidget {
  final Package package;
  final List<String> selectedFacilities;
  final List<String> selectedAmenities;

  BookingScreen({
    required this.package,
    required this.selectedFacilities,
    required this.selectedAmenities,
  });

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    TextEditingController mobileController = TextEditingController();
    TextEditingController eventnameController = TextEditingController();
    TextEditingController eventdateController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: Text(package.eventName)),
      body: ListView(
        children: <Widget>[
          const SizedBox(height: 10.0),
          Container(
            padding: const EdgeInsets.only(left: 20),
            height: 250.0,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              primary: false,
              itemCount: package.subImageUrls.length,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 10.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10.0),
                    child: Image.network(
                      "https://drive.google.com/thumbnail?sz=w400-h400&id=${package.subImageUrls[index].split('/')[5]}",
                      height: 250.0,
                      width: MediaQuery.of(context).size.width - 40.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            primary: false,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      package.eventName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                      ),
                      maxLines: 2,
                      textAlign: TextAlign.left,
                    ),
                  ),
                  // IconButton(
                  //   icon: const Icon(
                  //     Icons.bookmark,
                  //   ),
                  //   onPressed: () {},
                  // ),
                ],
              ),
              Row(
                children: <Widget>[
                  // Icon(
                  //   Icons.location_on,
                  //   size: 14,
                  //   color: Colors.blueGrey[300],
                  // ),
                  Text('\u20B9', style: TextStyle(color: Colors.blueGrey[300])),
                  const SizedBox(width: 3),
                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      package.price,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Colors.blueGrey[300],
                      ),
                      maxLines: 1,
                      textAlign: TextAlign.left,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Container(
                alignment: Alignment.centerLeft,
                child: const Text(
                  "Details",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  maxLines: 1,
                  textAlign: TextAlign.left,
                ),
              ),
              const SizedBox(height: 10.0),
              Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  package.description,
                  style: const TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 15.0,
                  ),
                  textAlign: TextAlign.left,
                ),
              ),
              const SizedBox(height: 10.0),
              const Text(
                'This package includes:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  height: 3,
                ),
              ),
              RichText(
                text: const TextSpan(
                  // style: TextStyle(
                  //   fontWeight: FontWeight.normal,
                  //   fontSize: 15.0,
                  // ),
                  children: [
                    TextSpan(
                      text: 'Photography Output:\n',
                      style: TextStyle(fontWeight: FontWeight.bold, height: 3),
                    ),
                    TextSpan(
                      style: TextStyle(height: 2),
                      text:
                          '''- Wedding Photos (Raw and Edited: high-resolution unedited images and edited, print-ready images)
- Wedding Eve Party Function Photos (Raw and Edited)
- Candid Photos
- 40 Leaf Wedding Album (2)
- Mini Album (2)
- Album Bag (2)
- Calendar (2)
- Photo Frame (4)
- Reel Video (Optional)
- Live Photo Sharing (Depending on Network Availability) \n''',
                    ),
                    TextSpan(
                      text: 'Terms and Conditions:\n',
                      style: TextStyle(fontWeight: FontWeight.bold, height: 3),
                    ),
                    TextSpan(
                      style: TextStyle(height: 1.5),
                      text:
                          '''* Additional charges will apply for any additional services or requirements.
* Total Quotation: ₹54,000
* Advance payment is required to confirm the booking and avoid last-minute rush.
* Advance Payment: Any amount is accepted as advance to secure the booking.
* Album Creation: Design will be provided after selection of photos within a maximum of 20 days.
* Album Selection Process: Must be completed within 6 months to avoid loss of files and other accidental issues.
* Delivery Timeline: Final videos and album will be delivered together.
* Quality and Style: AKHIL KKT reserves the right to maintain its artistic style and quality standards.
* Equipment Failure: In case of equipment failure, AKHIL KKT will make reasonable efforts to replace or repair equipment.
* Force Majeure: AKHIL KKT is not liable for unforeseen circumstances beyond its control.''',
                    ),
                  ],
                ),
              ),
              ContactSection(
                nameController: nameController,
                eventdateController: eventdateController,
                eventnameController: eventnameController,
                mobileController: mobileController,
                onloading: (value) => {},
                color: Colors.transparent,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

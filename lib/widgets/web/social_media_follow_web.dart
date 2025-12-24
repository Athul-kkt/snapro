import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialMediaScreenWeb extends StatelessWidget {
  const SocialMediaScreenWeb({super.key, required this.screenSize});

  final Size screenSize;
  Future<void> launchInBrowser(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenSize.width,
      padding: const EdgeInsets.fromLTRB(25, 20, 25, 60),
      color: CustomColor.bgLight1,
      child: Column(
        children: [
          const Text(
            "Follow us on",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: CustomColor.whitePrimary,
            ),
          ),
          const SizedBox(height: 50),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // platforms

              // skills
              Flexible(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Wrap(
                    spacing: 10.0,
                    runSpacing: 10.0,
                    children: [
                      InkWell(
                        child: Wrap(
                          spacing: 10.0,
                          runSpacing: 10.0,
                          alignment: WrapAlignment.center,
                          children: [
                            Chip(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12.0,
                                horizontal: 16.0,
                              ),
                              backgroundColor: CustomColor.bgLight2,
                              label: const Text(
                                "YouTube",
                                style: TextStyle(
                                  color: CustomColor.whitePrimary,
                                ),
                              ),
                              avatar: Image.asset("assets/icons/youtube.png"),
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
                      InkWell(
                        child: Wrap(
                          spacing: 10.0,
                          runSpacing: 10.0,
                          alignment: WrapAlignment.center,
                          children: [
                            Chip(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12.0,
                                horizontal: 16.0,
                              ),
                              backgroundColor: CustomColor.bgLight2,
                              label: const Text(
                                "Instagram",
                                style: TextStyle(
                                  color: CustomColor.whitePrimary,
                                ),
                              ),
                              avatar: Image.asset(
                                "assets/icons/instagramColor.png",
                              ),
                            ),
                          ],
                        ),
                        onTap: () async {
                          launchInBrowser(
                            Uri.parse("https://www.instagram.com/akhil_kkt"),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

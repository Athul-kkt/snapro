import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/constents/size.dart';
import 'package:snapro/model/booking.dart';
import 'package:snapro/services/booking_service.dart';
import 'package:snapro/utils/booking_provider.dart';
import 'package:url_launcher/url_launcher.dart';

import 'custom_text_field.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({
    super.key,
    required this.eventdateController,
    required this.eventnameController,
    required this.mobileController,
    required this.nameController,
    this.endtimeController,
    this.starttimeController,
    required this.onloading,
    this.color = CustomColor.textWhite,
  });
  final TextEditingController nameController;
  final TextEditingController mobileController;
  final TextEditingController eventnameController;
  final TextEditingController eventdateController;
  final TextEditingController? starttimeController;
  final TextEditingController? endtimeController;
  final Function(bool) onloading;
  final Color color;

  launchWhatsappWithMobileNumber(String mobileNumber, String message) async {
    final url = "whatsapp://send?phone=$mobileNumber&text=$message";
    if (await canLaunchUrl(Uri.parse(Uri.encodeFull(url)))) {
      await launchUrl(Uri.parse(Uri.encodeFull(url)));
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(25, 20, 25, 60),
      color: color,
      child: Column(
        children: [
          // title
          const Text(
            "Book Your Event",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: CustomColor.textblack,
            ),
          ),

          ConstrainedBox(
            constraints: const BoxConstraints(
              // maxWidth: 700,
              maxHeight: 300,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth >= minWidthDesktop) {
                  return buildNameEmailFieldDesktop(
                    nameController,
                    mobileController,
                    eventnameController,
                    eventdateController,
                    // starttimeController!,
                    // endtimeController!
                  );
                }

                // else
                return buildNameEmailFieldMobile(
                  nameController,
                  mobileController,
                  eventnameController,
                  eventdateController,
                  // starttimeController!,
                  // endtimeController!
                );
              },
            ),
          ),
          // message
          // ConstrainedBox(
          //   constraints: const BoxConstraints(
          //     maxWidth: 700,
          //   ),
          //   child: const CustomTextField(
          //     hintText: "Your message",
          //     maxLines: 16,
          //   ),
          // ),
          // const SizedBox(height: 20),
          // send button
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: SizedBox(
              width: 150,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: CustomColor.blueButton,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10), // <-- Radius
                  ),
                ),
                onPressed: () async {
                  onloading(true);
                  if (nameController.text != '' &&
                      mobileController.text != '' &&
                      eventdateController.text != '') {
                    await BookingService(BookingProvider())
                        .createBooking(
                          Booking(
                            name: nameController.text,
                            mobile: mobileController.text,
                            eventName: eventnameController.text,
                            eventDate: eventdateController.text,
                            createdOn: DateTime.now().toString(),
                          ),
                        )
                        .then((message) {
                          if (message.contains(
                            'Booking created successfully',
                          )) {
                            Fluttertoast.showToast(
                              msg: message,
                              timeInSecForIosWeb: 3,
                              toastLength: Toast.LENGTH_LONG,
                              gravity: ToastGravity.SNACKBAR,
                              textColor: Colors.white,
                              fontSize: 14.0,
                              webPosition: "center",
                              webBgColor:
                                  "linear-gradient(to left, #252734, #252734)",
                            );
                          } else {
                            Fluttertoast.showToast(
                              msg: message,
                              timeInSecForIosWeb: 3,
                              toastLength: Toast.LENGTH_LONG,
                              gravity: ToastGravity.SNACKBAR,
                              textColor: Colors.white,
                              fontSize: 14.0,
                              webPosition: "center",
                              webBgColor:
                                  "linear-gradient(to left, #252734, #252734)",
                            );
                          }
                        })
                        .whenComplete(() {
                          eventnameController.clear();
                          eventdateController.clear();
                          nameController.clear();
                          mobileController.clear();
                          onloading(false);
                        });
                  } else {
                    onloading(false);
                    Fluttertoast.showToast(
                      msg: "Please fill all fields",
                      timeInSecForIosWeb: 3,
                      toastLength: Toast.LENGTH_LONG,
                      gravity: ToastGravity.SNACKBAR,
                      textColor: Colors.white,
                      fontSize: 14.0,
                      webPosition: "center",
                      webBgColor: "linear-gradient(to left, #252734, #252734)",
                    );
                  }
                },
                child: const Text(
                  "Book Now",
                  style: TextStyle(
                    // fontWeight: FontWeight.w900,
                    color: CustomColor.textWhite,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),

          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 300),
            child: const Divider(),
          ),
          // const SizedBox(height: 15),

          // SNS icon button links
          1 == 1
              ? SizedBox()
              : Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    // InkWell(
                    //   onTap: () {
                    //     js.context.callMethod('open', [SnsLinks.github]);
                    //   },
                    //   child: Image.asset(
                    //     "assets/icons/github.png",
                    //     width: 28,
                    //   ),
                    // ),
                    // InkWell(
                    //   onTap: () {
                    //     js.context.callMethod('open', [SnsLinks.linkedIn]);
                    //   },
                    //   child: Image.asset(
                    //     "assets/icons/linkedin.png",
                    //     width: 28,
                    //   ),
                    // ),
                    InkWell(
                      onTap: () {
                        // js.context.callMethod('open', [SnsLinks.facebook]);
                      },
                      child: Container(
                        color: CustomColor.textblack,
                        child: Image.asset(
                          "assets/icons/facebook.png",
                          width: 28,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        // js.context.callMethod('open', [SnsLinks.instagram]);
                      },
                      child: Container(
                        color: CustomColor.textblack,
                        child: Image.asset(
                          "assets/icons/instagram.png",
                          width: 28,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        // js.context.callMethod('open', [SnsLinks.telegram]);
                      },
                      child: Container(
                        color: CustomColor.textblack,
                        child: Image.asset(
                          "assets/icons/telegram.png",
                          width: 28,
                        ),
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  Column buildNameEmailFieldDesktop(
    TextEditingController nameController,
    TextEditingController mobileController,
    TextEditingController eventnameController,
    TextEditingController eventdateController,
    // TextEditingController starttimeController,
    // TextEditingController endtimeController
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(width: 15),
            Flexible(
              child: SizedBox(
                width: 300,
                child: CustomTextField(
                  hintText: "Your name",
                  controller: nameController,
                ),
              ),
            ),
            const SizedBox(width: 15),
            // email
            Flexible(
              child: SizedBox(
                width: 300,
                child: CustomTextField(
                  hintText: "Mobile",
                  controller: mobileController,
                  inputType: TextInputType.phone,
                ),
              ),
            ),
            const SizedBox(width: 15),
            // email
            // Flexible(
            //   child: CustomTextField(
            //     hintText: "Event Name",
            //     controller: eventnameController,
            //   ),
            // ),
            // const SizedBox(width: 15),
            // Flexible(
            //   child: CustomTextField(
            //     hintText: "Event Date",
            //     controller: eventdateController,
            //     inputType: TextInputType.datetime,
            //   ),
            // ),
          ],
        ),
        const SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(width: 15),
            Flexible(
              child: SizedBox(
                width: 300,
                child: CustomTextField(
                  hintText: "Event Name",
                  controller: eventnameController,
                ),
              ),
            ),
            const SizedBox(width: 15),
            Flexible(
              child: SizedBox(
                width: 300,
                child: CustomTextField(
                  hintText: "Event Date",
                  controller: eventdateController,
                  inputType: TextInputType.datetime,
                ),
              ),
            ),
            const SizedBox(width: 15),
            // email
            // Flexible(
            //   child: CustomTextField(
            //       hintText: "Event Start Time",
            //       controller: starttimeController,
            //       inputType: TextInputType.datetime),
            // ),
            // const SizedBox(width: 15),
            // // email
            // Flexible(
            //   child: CustomTextField(
            //     hintText: "Event End Time",
            //     controller: endtimeController,
            //     inputType: TextInputType.datetime,
            //   ),
            // ),
          ],
        ),
      ],
    );
  }

  Column buildNameEmailFieldMobile(
    TextEditingController nameController,
    TextEditingController mobileController,
    TextEditingController eventnameController,
    TextEditingController eventdateController,
    // TextEditingController starttimeController,
    // TextEditingController endtimeController
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // name
        Flexible(
          child: CustomTextField(
            hintText: "Your name",
            controller: nameController,
          ),
        ),
        SizedBox(height: 15),
        // email
        Flexible(
          child: CustomTextField(
            hintText: "Mobile",
            controller: mobileController,
            inputType: TextInputType.phone,
          ),
        ),
        SizedBox(height: 15),
        // email
        Flexible(
          child: CustomTextField(
            hintText: "Event Name",
            controller: eventnameController,
          ),
        ),
        SizedBox(height: 15),
        // email
        Flexible(
          child: CustomTextField(
            hintText: "Event Date",
            controller: eventdateController,
            inputType: TextInputType.datetime,
          ),
        ),
        SizedBox(height: 15),
        // email
        // Flexible(
        //   child: CustomTextField(
        //     hintText: "Event Start Time",
        //     controller: starttimeController,
        //     inputType: TextInputType.datetime,
        //   ),
        // ),
        // SizedBox(height: 15),
        // // email
        // Flexible(
        //   child: CustomTextField(
        //     hintText: "Event End Time",
        //     controller: endtimeController,
        //     inputType: TextInputType.datetime,
        //   ),
        // ),
      ],
    );
  }
}

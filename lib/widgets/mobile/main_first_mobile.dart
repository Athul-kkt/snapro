import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/services/booking_service.dart';
import 'package:snapro/utils/booking_provider.dart';
import 'package:snapro/utils/folder_content_provider.dart';
import 'package:snapro/widgets/edit_highlight_page.dart';
import 'package:snapro/widgets/mobile/add_event_page.dart';
import 'package:snapro/widgets/mobile/view_all_bookings_mobile.dart';
import 'package:snapro/widgets/mobile/view_all_events.dart';
import 'package:snapro/services/database_service.dart';
import 'package:snapro/utils/event_provider.dart';
import 'package:provider/provider.dart';

class MainFirstScreenMobile extends StatefulWidget {
  const MainFirstScreenMobile({
    super.key,
    required this.screenSize,
    required this.onContactButtonTap,
    required this.onloading,
    this.adminLoggedin = false,
    required this.eventIdController,
  });

  final Size screenSize;
  final Function(int) onContactButtonTap;
  final Function(bool) onloading;
  final bool adminLoggedin;
  final TextEditingController eventIdController;

  @override
  State<MainFirstScreenMobile> createState() => _MainFirstScreenMobileState();
}

class _MainFirstScreenMobileState extends State<MainFirstScreenMobile> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: widget.screenSize.height * 0.8,
      constraints: const BoxConstraints(minHeight: 450),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ShaderMask(
              shaderCallback: (bounds) {
                return LinearGradient(
                  colors: [
                    CustomColor.scaffoldbg.withOpacity(0.6),
                    CustomColor.scaffoldbg.withOpacity(0.6),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ).createShader(bounds);
              },
              blendMode: BlendMode.srcATop,
              child: Image.asset(
                "assets/images/Logo.png",
                width: widget.screenSize.width * 0.4,
              ),
            ),
            const SizedBox(height: 15),
            const SizedBox(height: 15),
            SizedBox(
              width: 200,
              child: TextFormField(
                controller: widget.eventIdController,
                decoration: InputDecoration(
                  hintText: 'Event ID',
                  fillColor: CustomColor.whitePrimary,
                  filled: true,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 15.0,
                    horizontal: 20.0,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: const BorderSide(
                      color: CustomColor.bluePrimary,
                      width: 2.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: const BorderSide(
                      color: CustomColor.bluePrimary,
                      width: 2.0,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: 200,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: CustomColor.bluePrimary,
                ),
                onPressed: () async {
                  widget.onloading(true);
                  if (widget.eventIdController.text != '') {
                    EventProvider eventProvider = Provider.of<EventProvider>(
                      context,
                      listen: false,
                    );
                    await DatabaseService(
                          eventProvider,
                          Provider.of<FolderContentProvider>(
                            context,
                            listen: false,
                          ),
                        )
                        .getEventById(widget.eventIdController.text)
                        .then((message) {
                          if (message.contains(
                            'Document fetched successfully',
                          )) {
                            Fluttertoast.showToast(
                              msg: "Loaded Successfully",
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
                          widget.onloading(false);
                          widget.onContactButtonTap(2);
                        });
                  } else {
                    Fluttertoast.showToast(
                      msg: "Enter a valid event ID",
                      timeInSecForIosWeb: 3,
                      toastLength: Toast.LENGTH_LONG,
                      gravity: ToastGravity.SNACKBAR,
                      textColor: Colors.white,
                      fontSize: 14.0,
                      webPosition: "center",
                      webBgColor: "linear-gradient(to left, #252734, #252734)",
                    );
                    widget.onloading(false);
                  }
                },
                child: const Text(
                  "Submit",
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: CustomColor.whitePrimary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            widget.adminLoggedin
                ? Column(
                    children: [
                      SizedBox(
                        width: 200,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: CustomColor.bluePrimary,
                          ),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AddEventPage(),
                            ),
                          ),
                          child: const Text(
                            "Add Event",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: CustomColor.whitePrimary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: 200,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: CustomColor.bluePrimary,
                          ),
                          onPressed: () {
                            EventProvider eventProvider =
                                Provider.of<EventProvider>(
                                  context,
                                  listen: false,
                                );
                            DatabaseService(
                              eventProvider,
                              Provider.of<FolderContentProvider>(
                                context,
                                listen: false,
                              ),
                            ).getAllEvents();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ViewAllEvents(),
                              ),
                            );
                          },
                          child: const Text(
                            "View Event",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: CustomColor.whitePrimary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: 200,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: CustomColor.bluePrimary,
                          ),
                          onPressed: () {
                            BookingProvider bookingProvider =
                                Provider.of<BookingProvider>(
                                  context,
                                  listen: false,
                                );
                            BookingService(bookingProvider).getAllBookings();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const ViewAllBookingsMobile(),
                              ),
                            );
                          },
                          child: const Text(
                            "View Booking",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: CustomColor.whitePrimary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: 200,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: CustomColor.bluePrimary,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const EditHighlightsPage(),
                              ),
                            );
                          },
                          child: const Text(
                            "Edit Highlights",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: CustomColor.whitePrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : SizedBox(
                    width: 200,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: CustomColor.bluePrimary,
                      ),
                      onPressed: () => widget.onContactButtonTap(2),
                      child: const Text(
                        "Book an event",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: CustomColor.whitePrimary,
                        ),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

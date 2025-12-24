import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/services/booking_service.dart';
import 'package:snapro/services/database_service.dart';
import 'package:snapro/utils/booking_provider.dart';
import 'package:snapro/utils/event_provider.dart';
import 'package:snapro/utils/folder_content_provider.dart';
import 'package:snapro/widgets/edit_highlight_page.dart';
import 'package:snapro/widgets/mobile/add_event_page.dart';
import 'package:snapro/widgets/web/add_event_page_web.dart';
import 'package:snapro/widgets/web/view_all_bookings_web.dart';
import 'package:snapro/widgets/web/view_all_events_web.dart';
import 'package:provider/provider.dart';

class MainFIrstScreenWeb extends StatelessWidget {
  const MainFIrstScreenWeb({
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
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: screenSize.height * 0.8,
      constraints: const BoxConstraints(minHeight: 350),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 15),
                SizedBox(
                  width: 200,
                  child: TextField(
                    controller: eventIdController,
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
                      onloading(true);
                      if (eventIdController.text != '') {
                        EventProvider eventProvider =
                            Provider.of<EventProvider>(context, listen: false);
                        await DatabaseService(
                              eventProvider,
                              Provider.of<FolderContentProvider>(
                                context,
                                listen: false,
                              ),
                            )
                            .getEventById(eventIdController.text)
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
                              onloading(false);
                              onContactButtonTap(2);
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
                          webBgColor:
                              "linear-gradient(to left, #252734, #252734)",
                        );
                        onloading(false);
                      }
                    },
                    child: const Text(
                      "Submit",
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                adminLoggedin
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
                                  builder: (context) => const AddEventPageWeb(),
                                ),
                              ),
                              child: const Text(
                                "Add Event",
                                style: TextStyle(fontWeight: FontWeight.w900),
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
                                    builder: (context) =>
                                        const ViewAllEventsWeb(),
                                  ),
                                );
                              },
                              child: const Text(
                                "View Event",
                                style: TextStyle(fontWeight: FontWeight.w900),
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
                                BookingService(
                                  bookingProvider,
                                ).getAllBookings();
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const ViewAllBookingsWeb(),
                                  ),
                                );
                              },
                              child: const Text(
                                "View Booking",
                                style: TextStyle(fontWeight: FontWeight.w900),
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
                                style: TextStyle(fontWeight: FontWeight.w900),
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
                          onPressed: () => onContactButtonTap(2),
                          child: const Text(
                            "Book an event",
                            style: TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ),
                      ),
              ],
            ),
          ),
          Image.asset("assets/images/Logo.png", width: 300),
        ],
      ),
    );
  }
}

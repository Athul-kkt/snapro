import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/services/database_service.dart';
import 'package:snapro/utils/event_provider.dart';
import 'package:snapro/utils/folder_content_provider.dart';
import 'package:snapro/widgets/mobile/photo_collage.dart';
import 'package:provider/provider.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      constraints: const BoxConstraints(minHeight: 450),
      child: const Stack(
        alignment: Alignment.bottomCenter,
        children: [PhotoCollageScreen(), EventSearch()],
      ),
    );
  }
}

class EventSearch extends StatefulWidget {
  const EventSearch({super.key});

  @override
  State<EventSearch> createState() => _EventSearchState();
}

class _EventSearchState extends State<EventSearch> {
  loading(bool loading) {
    setState(() {
      isLoading = loading;
    });
  }

  void _submit(String value) async {
    loading(true);
    if (value != '') {
      EventProvider eventProvider = Provider.of<EventProvider>(
        context,
        listen: false,
      );
      FolderContentProvider filecontentProvider =
          Provider.of<FolderContentProvider>(context, listen: false);
      await DatabaseService(eventProvider, filecontentProvider)
          .getEventById(value)
          .then((message) {
            if (message.contains('Document fetched successfully')) {
              Fluttertoast.showToast(
                msg: "Loaded Successfully",
                timeInSecForIosWeb: 3,
                toastLength: Toast.LENGTH_LONG,
                gravity: ToastGravity.SNACKBAR,
                textColor: Colors.white,
                fontSize: 14.0,
                webPosition: "center",
                webBgColor: "linear-gradient(to left, #252734, #252734)",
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
                webBgColor: "linear-gradient(to left, #252734, #252734)",
              );
            }
          })
          .whenComplete(() {
            loading(false);
            // onContactButtonTap(2);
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
    }
    loading(false);
  }

  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    TextEditingController eventIdController = TextEditingController();

    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      shadowColor: CustomColor.whitePrimary,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(
                0.7,
              ), // Shadow color with transparency
              spreadRadius: 30, // How wide the shadow spreads
              blurRadius: 80, // Softness of the shadow edges
              offset: const Offset(10, 10), // Position of the shadow (x, y)
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 400,
                child: TextFormField(
                  controller: eventIdController,
                  onFieldSubmitted: (value) => _submit,
                  decoration: InputDecoration(
                    hintText: 'Event ID',
                    fillColor: CustomColor.whitePrimary,
                    filled: true,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 15.0,
                      horizontal: 20.0,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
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
              const SizedBox(height: 15),
              SizedBox(
                width: 400,
                child: isLoading
                    ? const SpinKitFadingCube(
                        size: 30,
                        color: CustomColor.bluePrimary,
                      )
                    : ElevatedButton(
                        onPressed: () => _submit(eventIdController.text),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CustomColor.blueButton,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              10,
                            ), // <-- Radius
                          ),
                        ),
                        child: const Text(
                          'Submit',
                          style: TextStyle(
                            // fontWeight: FontWeight.w900,
                            color: CustomColor.textWhite,
                          ),
                        ),
                      ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: 400,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: CustomColor.blueButton,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // <-- Radius
                    ),
                  ),
                  child: const Text(
                    'Book Your Event',
                    style: TextStyle(
                      // fontWeight: FontWeight.w900,
                      color: CustomColor.textWhite,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

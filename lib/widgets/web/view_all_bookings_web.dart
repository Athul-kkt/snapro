import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/model/booking.dart';
import 'package:snapro/pages/loading_page.dart';
import 'package:snapro/services/booking_service.dart';
import 'package:snapro/utils/booking_provider.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ViewAllBookingsWeb extends StatelessWidget {
  const ViewAllBookingsWeb({super.key});

  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      throw 'Could not launch $launchUri';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BookingProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: CustomColor.scaffoldbg,
          appBar: AppBar(
            backgroundColor: CustomColor.bluePrimary,
            title: const Text(
              "View All Booking",
              style: TextStyle(
                fontSize: 20,
                height: 1.5,
                fontWeight: FontWeight.bold,
                color: CustomColor.hintDark,
              ),
            ),
          ),
          body: provider.booking.isEmpty
              ? LoadingPage()
              : ExpandableListView(
                  booking: provider.booking,
                  makePhoneCall: _makePhoneCall,
                  launchInBrowser: _launchInBrowser,
                ),
          // ListView.builder(
          //     itemCount: provider.booking.length,
          //     itemBuilder: (BuildContext context, int index) {
          //       return Card(
          //         color: CustomColor.textFieldBg,
          //         child: ListTile(
          //           leading: IconButton(
          //             onPressed: () => _launchInBrowser(Uri.parse(
          //                 "https://wa.me/+91${provider.booking[index].mobile}")),
          //             icon: const Icon(
          //               FontAwesomeIcons.whatsapp,
          //               color: Colors.green,
          //               size: 40,
          //             ),
          //           ),
          //           trailing: IconButton(
          //             onPressed: () =>
          //                 _makePhoneCall(provider.booking[index].mobile),
          //             icon: const Icon(
          //               Icons.call,
          //               color: Colors.green,
          //               size: 40,
          //             ),
          //           ),
          //           title: Text(provider.booking[index].name),
          //           subtitle: Column(
          //             crossAxisAlignment: CrossAxisAlignment.start,
          //             mainAxisSize: MainAxisSize.min,
          //             children: [
          //               Text(provider.booking[index].mobile),
          //               Text(provider.booking[index].eventName +
          //                   " on " +
          //                   provider.booking[index].eventDate),
          //             ],
          //           ),
          //         ),
          //       );
          //     })
        );
      },
    );
  }
}

class ExpandableListView extends StatefulWidget {
  const ExpandableListView({
    super.key,
    required this.booking,
    required this.makePhoneCall,
    required this.launchInBrowser,
  });
  final List<Booking> booking;
  final Function(String) makePhoneCall;
  final Function(Uri) launchInBrowser;

  @override
  _ExpandableListViewState createState() => _ExpandableListViewState();
}

class _ExpandableListViewState extends State<ExpandableListView> {
  int? _expandedIndex;
  bool? confirmed;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.5,
        child: ListView.builder(
          itemCount: widget.booking.length,
          itemBuilder: (context, index) {
            final isExpanded = _expandedIndex == index;
            bool confirmed = widget.booking[index].confirmed! == true;
            return Card(
              color: CustomColor.textFieldBg,
              child: Column(
                children: [
                  Container(
                    color: widget.booking[index].confirmed!
                        ? const Color.fromARGB(255, 126, 226, 130)
                        : CustomColor.whiteSecondary,
                    child: ListTile(
                      title: Text(widget.booking[index].name),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [Text(widget.booking[index].eventName)],
                      ),
                      onTap: () {
                        setState(() {
                          _expandedIndex = isExpanded ? null : index;
                        });
                      },
                    ),
                  ),
                  if (isExpanded)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Event Nmae : ${widget.booking[index].eventName}",
                              ),
                              Text(
                                "Event Date : ${widget.booking[index].eventDate}",
                              ),
                              Text("Contact : ${widget.booking[index].mobile}"),
                              Card(
                                child: SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.3,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      children: [
                                        const Text("Event Confirmed :  "),
                                        Transform.scale(
                                          scale: 0.5,
                                          child: Switch(
                                            value: confirmed,
                                            activeColor:
                                                CustomColor.bluePrimary,
                                            onChanged: (value) async {
                                              setState(() {
                                                confirmed = value;
                                                widget
                                                        .booking[index]
                                                        .confirmed =
                                                    value;
                                              });
                                              await BookingService(
                                                BookingProvider(),
                                              ).updateBooking(
                                                widget.booking[index],
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              InkWell(
                                child: Card(
                                  child: SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width * 0.3,
                                    child: const Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          Text("Message on whatsapp"),
                                          Icon(
                                            FontAwesomeIcons.whatsapp,
                                            color: Colors.green,
                                            size: 15,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  // trailing:
                                ),
                                onTap: () => widget.launchInBrowser(
                                  Uri.parse(
                                    "https://wa.me/+91${widget.booking[index].mobile}",
                                  ),
                                ),
                              ),
                              InkWell(
                                child: Card(
                                  child: SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width * 0.3,
                                    child: const Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          Text("Call Directly"),
                                          Icon(
                                            FontAwesomeIcons.phone,
                                            color: Colors.green,
                                            size: 15,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  // trailing:
                                ),
                                onTap: () => widget.makePhoneCall(
                                  widget.booking[index].mobile,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

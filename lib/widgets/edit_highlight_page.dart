import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/model/highlights.dart';
import 'package:snapro/pages/loading_page.dart';
import 'package:snapro/services/highlight_service.dart';
import 'package:snapro/utils/hightlights_provider.dart';
import 'package:snapro/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class EditHighlightsPage extends StatefulWidget {
  const EditHighlightsPage({super.key});

  @override
  State<EditHighlightsPage> createState() => _EditHighlightsPageState();
}

class _EditHighlightsPageState extends State<EditHighlightsPage> {
  Map<String, String> links = {};
  Map<String, String> videoLinks = {};
  TextEditingController _highlightIdController = TextEditingController();
  TextEditingController _activeDaysController = TextEditingController();
  TextEditingController _linknameController = TextEditingController();
  TextEditingController _linkController = TextEditingController();
  bool loading = false;

  void _addhighlight(String link, String linkName, bool isVideo) {
    if (linkName != '' && link != '') {
      setState(() {
        if (isVideo) {
          videoLinks[linkName] = link;
        } else {
          links[linkName] = link;
        }

        _linkController.clear();
        _linknameController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HighlightProvider>(
      builder: (context, highlightProvider, _) {
        // ignore: unnecessary_null_comparison
        if (highlightProvider.highlights != null) {
          links = highlightProvider.highlights[0].photoLinks;
          videoLinks = highlightProvider.highlights[0].videoLinks;
          _highlightIdController.text = highlightProvider.highlights[0].id;
          _activeDaysController.text =
              "${highlightProvider.highlights[0].activeDays}";
        }
        return Scaffold(
          backgroundColor: CustomColor.scaffoldbg,
          appBar: AppBar(
            backgroundColor: CustomColor.bluePrimary,
            title: const Text(
              "Add Highlight",
              style: TextStyle(
                fontSize: 20,
                height: 1.5,
                fontWeight: FontWeight.bold,
                color: CustomColor.hintDark,
              ),
            ),
          ),
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CustomTextField(
                          hintText: "Highlight ID",
                          controller: _highlightIdController,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CustomTextField(
                          hintText: "Highlight Expires In",
                          controller: _activeDaysController,
                          inputType: TextInputType.number,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CustomTextField(
                          hintText: "Link Name",
                          controller: _linknameController,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CustomTextField(
                          hintText: "Link",
                          maxLines: 5,
                          controller: _linkController,
                        ),
                      ),
                      SizedBox(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: CustomColor.bluePrimary,
                                  ),
                                  onPressed: () {
                                    if (_linknameController.text != '' &&
                                        _linkController.text != '') {
                                      _addhighlight(
                                        _linkController.text,
                                        _linknameController.text,
                                        false,
                                      );
                                      Fluttertoast.showToast(
                                        msg: "Link Added",
                                        toastLength: Toast.LENGTH_LONG,
                                        gravity: ToastGravity.SNACKBAR,
                                        textColor: Colors.white,
                                        fontSize: 14.0,
                                        webPosition: "center",
                                        webBgColor:
                                            "linear-gradient(to left, #252734, #252734)",
                                      );
                                    } else if (_linkController.text == '') {
                                      Fluttertoast.showToast(
                                        msg: "Link Field is Empty",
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
                                        msg: "Field is Empty",
                                        toastLength: Toast.LENGTH_LONG,
                                        gravity: ToastGravity.SNACKBAR,
                                        textColor: Colors.white,
                                        fontSize: 14.0,
                                        webPosition: "center",
                                        webBgColor:
                                            "linear-gradient(to left, #252734, #252734)",
                                      );
                                    }
                                  },
                                  child: const Text(
                                    "Add Photo Link",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w300,
                                      color: CustomColor.whitePrimary,
                                    ),
                                  ),
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: CustomColor.bluePrimary,
                                  ),
                                  onPressed: () {
                                    if (_linknameController.text != '' &&
                                        _linkController.text != '') {
                                      _addhighlight(
                                        _linkController.text,
                                        _linknameController.text,
                                        true,
                                      );
                                      Fluttertoast.showToast(
                                        msg: "Link Added",
                                        toastLength: Toast.LENGTH_LONG,
                                        gravity: ToastGravity.SNACKBAR,
                                        textColor: Colors.white,
                                        fontSize: 14.0,
                                        webPosition: "center",
                                        webBgColor:
                                            "linear-gradient(to left, #252734, #252734)",
                                      );
                                    } else if (_linkController.text == '') {
                                      Fluttertoast.showToast(
                                        msg: "Link Field is Empty",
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
                                        msg: "Field is Empty",
                                        toastLength: Toast.LENGTH_LONG,
                                        gravity: ToastGravity.SNACKBAR,
                                        textColor: Colors.white,
                                        fontSize: 14.0,
                                        webPosition: "center",
                                        webBgColor:
                                            "linear-gradient(to left, #252734, #252734)",
                                      );
                                    }
                                  },
                                  child: const Text(
                                    "Add Video Link",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w300,
                                      color: CustomColor.whitePrimary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: CustomColor.bluePrimary,
                              ),
                              onPressed: () async {
                                setState(() {
                                  loading = true;
                                });
                                if (_highlightIdController.text != '' &&
                                    _activeDaysController.text != '') {
                                  await HighlightEventService(
                                        HighlightProvider(),
                                      )
                                      .updateHighlight(
                                        Highlight(
                                          id: _highlightIdController.text,
                                          active: true,
                                          activeDays: int.parse(
                                            _activeDaysController.text,
                                          ),
                                          createdBy: FirebaseAuth
                                              .instance
                                              .currentUser!
                                              .email!,
                                          photoLinks: links,
                                          createdOn: Timestamp.fromDate(
                                            DateTime.now(),
                                          ),
                                          updatedOn: Timestamp.fromDate(
                                            DateTime.now(),
                                          ),
                                          updatedBy: "",
                                          videoLinks: videoLinks,
                                        ),
                                      )
                                      .then((message) {
                                        if (message.contains(
                                          'highlight created successfully',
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
                                      .whenComplete(
                                        () => Navigator.pop(context),
                                      );
                                }
                              },
                              child: const Text(
                                "Submit Highlight",
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: CustomColor.whitePrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Text(
                        "Photo Links",
                        style: TextStyle(color: CustomColor.bluePrimary),
                      ),
                      SizedBox(
                        height: 300,
                        child: ListView.builder(
                          itemCount: links.keys.toList().length,
                          itemBuilder: (BuildContext context, int index) {
                            return Card(
                              color: CustomColor.textFieldBg,
                              child: ListTile(
                                leading: const Icon(Icons.link),
                                trailing: SizedBox(
                                  width: 100,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      TextButton(
                                        onPressed: () {
                                          setState(() {
                                            _linkController.text =
                                                links[links.keys
                                                        .toList()[index]]
                                                    as String;
                                            _linknameController.text = links
                                                .keys
                                                .toList()[index];
                                          });
                                        },
                                        child: const Text(
                                          "Edit",
                                          style: TextStyle(
                                            color: CustomColor.hintDark,
                                            fontSize: 15,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            links.remove(
                                              links.keys.toList()[index],
                                            );
                                          });
                                        },
                                        icon: Icon(Icons.delete),
                                      ),
                                    ],
                                  ),
                                ),
                                title: Text(links.keys.toList()[index]),
                              ),
                            );
                          },
                        ),
                      ),
                      const Text(
                        "Video Links",
                        style: TextStyle(color: CustomColor.bluePrimary),
                      ),
                      SizedBox(
                        height: 300,
                        child: ListView.builder(
                          itemCount: videoLinks.keys.toList().length,
                          itemBuilder: (BuildContext context, int index) {
                            return Card(
                              color: CustomColor.textFieldBg,
                              child: ListTile(
                                leading: const Icon(Icons.link),
                                trailing: SizedBox(
                                  width: 100,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      TextButton(
                                        onPressed: () {
                                          setState(() {
                                            _linkController.text =
                                                videoLinks[videoLinks.keys
                                                        .toList()[index]]
                                                    as String;
                                            _linknameController.text =
                                                videoLinks.keys.toList()[index];
                                          });
                                        },
                                        child: const Text(
                                          "Edit",
                                          style: TextStyle(
                                            color: CustomColor.hintDark,
                                            fontSize: 15,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            videoLinks.remove(
                                              videoLinks.keys.toList()[index],
                                            );
                                          });
                                        },
                                        icon: Icon(Icons.delete),
                                      ),
                                    ],
                                  ),
                                ),
                                title: Text(videoLinks.keys.toList()[index]),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              loading ? const LoadingPage() : const SizedBox(),
            ],
          ),
        );
      },
    );
  }
}

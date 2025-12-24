import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/model/event.dart';
import 'package:snapro/model/event_type.dart';
import 'package:snapro/model/status.dart';
import 'package:snapro/pages/loading_page.dart';
import 'package:snapro/services/database_service.dart';
import 'package:snapro/utils/event_provider.dart';
import 'package:snapro/utils/folder_content_provider.dart';
import 'package:snapro/widgets/custom_text_field.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key, this.event, this.selectedDate});
  final Event? event;
  final DateTime? selectedDate;

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final TextEditingController _eventIdController = TextEditingController();
  final TextEditingController albumStatusController = TextEditingController();
  final TextEditingController _linkController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordController2 = TextEditingController();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController packageController = TextEditingController();
  final TextEditingController notesController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  EventType selectedType = EventType.wedding;
  Status selectedStatus = Status.enquiry;
  String selectedRequirement = 'Photography';
  bool isMoreEnabled = false;
  DateTime _selectedDate = DateTime.now();

  final formKey1 = GlobalKey<FormState>();
  bool loading = false;
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(), // Current date
      firstDate: DateTime(2000), // Earliest selectable date
      lastDate: DateTime(2100), // Latest selectable date
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.event != null) {
      nameController.text = widget.event!.name;
      numberController.text = widget.event!.number;
      dateController.text = widget.event!.eventDate ?? '';
      packageController.text = widget.event!.amount ?? '';
      selectedStatus = widget.event!.status;
      selectedRequirement = widget.event!.requirement;
      notesController.text = widget.event!.notes ?? '';
      selectedType = widget.event!.eventType ?? EventType.wedding;
      locationController.text = widget.event!.location ?? '';
      albumStatusController.text = widget.event!.albumStatus ?? '';
      _linkController.text = widget.event!.folderLink ?? '';
      _eventIdController.text = widget.event!.id ?? '';
    }
    if (widget.selectedDate != null) {
      _selectedDate = widget.selectedDate!;
      dateController.text = "${_selectedDate.toLocal()}".split(' ')[0];
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: CustomColor.whitePrimary,
        title: const Text(
          "Add Event",
          style: TextStyle(
            fontSize: 20,
            height: 1.5,
            fontWeight: FontWeight.bold,
            color: CustomColor.hintDark,
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff4568dc), Color(0xffb06ab3)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: SingleChildScrollView(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Form(
                        key: formKey1,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CustomTextField(
                                hintText: "Name",
                                controller: nameController,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CustomTextField(
                                hintText: "Number",
                                controller: numberController,
                                inputType: TextInputType.number,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Stack(
                                children: [
                                  CustomTextField(
                                    hintText: "Date",
                                    controller: dateController,
                                    inputType: TextInputType.number,
                                  ),
                                  Positioned(
                                    right: 10,
                                    top: 10,
                                    child: IconButton(
                                      icon: const Icon(Icons.calendar_today),
                                      onPressed: () =>
                                          _selectDate(context).then((_) {
                                            dateController.text =
                                                "${_selectedDate.toLocal()}"
                                                    .split(' ')[0];
                                          }),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CustomTextField(
                                hintText: "Package Amount",
                                controller: packageController,
                                inputType: TextInputType.number,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: CustomColor
                                      .whiteSecondary, // Same fill as text field
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Row(
                                  children: [
                                    const Text(
                                      "Status :    ",
                                      style: TextStyle(
                                        color: CustomColor.scaffoldbg,
                                      ),
                                    ),
                                    Expanded(
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<Status>(
                                          value: selectedStatus,
                                          onChanged: (val) => setState(
                                            () => selectedStatus = val!,
                                          ),
                                          items: Status.values
                                              .map(
                                                (status) => DropdownMenuItem(
                                                  value: status,
                                                  child: Text(
                                                    status.name,
                                                    style: const TextStyle(
                                                      color: CustomColor
                                                          .scaffoldbg,
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                ),
                                              )
                                              .toList(),
                                          icon: const Icon(
                                            Icons.arrow_drop_down,
                                            color: CustomColor.scaffoldbg,
                                          ),
                                          dropdownColor:
                                              CustomColor.whiteSecondary,
                                          isExpanded: true,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: CustomColor
                                      .whiteSecondary, // Same fill as text field
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Row(
                                  children: [
                                    const Text(
                                      "Requirement :    ",
                                      style: TextStyle(
                                        color: CustomColor.scaffoldbg,
                                      ),
                                    ),
                                    Expanded(
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: selectedRequirement,
                                          onChanged: (val) => setState(
                                            () => selectedRequirement = val!,
                                          ),
                                          items:
                                              [
                                                    'Photography',
                                                    'Videography',
                                                    'Both',
                                                  ]
                                                  .map(
                                                    (
                                                      reqirement,
                                                    ) => DropdownMenuItem(
                                                      value: reqirement,
                                                      child: Text(
                                                        reqirement,
                                                        style: const TextStyle(
                                                          color: CustomColor
                                                              .scaffoldbg,
                                                          fontSize: 16,
                                                        ),
                                                      ),
                                                    ),
                                                  )
                                                  .toList(),
                                          icon: const Icon(
                                            Icons.arrow_drop_down,
                                            color: CustomColor.scaffoldbg,
                                          ),
                                          dropdownColor:
                                              CustomColor.whiteSecondary,
                                          isExpanded: true,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CustomTextField(
                                hintText: "Notes",
                                controller: notesController,
                                inputType: TextInputType.text,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  isMoreEnabled = !isMoreEnabled;
                                });
                              },
                              child: Text(
                                isMoreEnabled
                                    ? "Show less details -"
                                    : "Add more details +",
                                style: const TextStyle(
                                  color: CustomColor.whiteSecondary,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            isMoreEnabled
                                ? Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: CustomColor
                                                .whiteSecondary, // Same fill as text field
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text(
                                                "Event Type :    ",
                                                style: TextStyle(
                                                  color: CustomColor.scaffoldbg,
                                                ),
                                              ),
                                              Expanded(
                                                child: DropdownButtonHideUnderline(
                                                  child: DropdownButton<EventType>(
                                                    value: selectedType,
                                                    onChanged: (val) =>
                                                        setState(
                                                          () => selectedType =
                                                              val!,
                                                        ),
                                                    items: EventType.values
                                                        .map(
                                                          (
                                                            event,
                                                          ) => DropdownMenuItem(
                                                            value: event,
                                                            child: Text(
                                                              event.name,
                                                              style: const TextStyle(
                                                                color: CustomColor
                                                                    .scaffoldbg,
                                                                fontSize: 16,
                                                              ),
                                                            ),
                                                          ),
                                                        )
                                                        .toList(),
                                                    icon: const Icon(
                                                      Icons.arrow_drop_down,
                                                      color: CustomColor
                                                          .scaffoldbg,
                                                    ),
                                                    dropdownColor: CustomColor
                                                        .whiteSecondary,
                                                    isExpanded: true,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          20,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: CustomTextField(
                                          hintText: "Location",
                                          controller: locationController,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: CustomTextField(
                                          hintText: "Event ID",
                                          controller: _eventIdController,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: CustomTextField(
                                          hintText: "Album Required?",
                                          controller: albumStatusController,
                                          inputType: TextInputType.number,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: CustomTextField(
                                          hintText: "Folder Link",
                                          controller: _linkController,
                                        ),
                                      ),
                                    ],
                                  )
                                : const SizedBox(height: 10),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: CustomColor.bluePrimary,
                              ),
                              onPressed: () async {
                                setState(() {
                                  loading = true;
                                });
                                if (nameController.text != '' &&
                                    numberController.text != '' &&
                                    FirebaseAuth.instance.currentUser!.email !=
                                        '') {
                                  await DatabaseService(
                                        EventProvider(),
                                        FolderContentProvider(),
                                      )
                                      .createEvent(
                                        Event(
                                          name: nameController.text,
                                          number: numberController.text,
                                          eventDate: dateController.text.isEmpty
                                              ? Timestamp.fromDate(
                                                  DateTime.now(),
                                                ).toString()
                                              : dateController.text,
                                          amount: packageController.text,
                                          status: selectedStatus,
                                          requirement: selectedRequirement,
                                          notes: notesController.text,
                                          eventType: selectedType,
                                          location: locationController.text,
                                          albumStatus:
                                              albumStatusController.text,
                                          folderLink:
                                              _linkController.text.isNotEmpty
                                              ? _linkController.text
                                                    .split('/')[5]
                                                    .split('=')[0]
                                                    .split('?')[0]
                                              : '',

                                          // Use the event ID if provided, otherwise generate a new one
                                          id: _eventIdController.text,
                                          active: true,
                                          createdBy: FirebaseAuth
                                              .instance
                                              .currentUser!
                                              .email!,
                                          photoLinks: {},
                                          createdOn: Timestamp.fromDate(
                                            DateTime.now(),
                                          ),
                                          updatedOn: Timestamp.fromDate(
                                            DateTime.now(),
                                          ),
                                          updatedBy: "",
                                          videoLinks: {},
                                        ),
                                        _eventIdController.text,
                                      )
                                      .then((message) {
                                        if (message.contains(
                                          'Event created successfully',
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
                                        Navigator.pop(context);
                                        // });
                                      });
                                }
                              },
                              child: const Text(
                                "Submit Event",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  color: CustomColor.whitePrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            loading ? const LoadingPage() : const SizedBox(),
          ],
        ),
      ),
    );
  }
}

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slider_drawer/flutter_slider_drawer.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/model/task.dart';
import 'package:snapro/pages/guest_home_page.dart';
import 'package:snapro/pages/landing_page.dart';
import 'package:snapro/services/booking_service.dart';
import 'package:snapro/services/database_service.dart';
import 'package:snapro/services/task_service.dart';
import 'package:snapro/utils/booking_provider.dart';
import 'package:snapro/utils/event_provider.dart';
import 'package:snapro/utils/folder_content_provider.dart';
import 'package:snapro/utils/task_provider.dart';
import 'package:snapro/utils/user_provider.dart';
import 'package:snapro/widgets/edit_highlight_page.dart';
import 'package:snapro/widgets/latest_event_photos_view.dart';
import 'package:snapro/widgets/mobile/add_event_page.dart';
import 'package:snapro/widgets/mobile/signup_page.dart';
import 'package:snapro/widgets/mobile/view_all_bookings_mobile.dart';
import 'package:snapro/widgets/mobile/view_all_events.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';

class AdminHomePage extends StatefulWidget {
  const AdminHomePage({super.key});

  @override
  State<AdminHomePage> createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {
  final _formKey = GlobalKey<FormState>();
  final _field1Controller = TextEditingController();
  final _field2Controller = TextEditingController();
  final _field3Controller = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  bool homeSelected = false;
  GlobalKey<SliderDrawerState> drawerKey = GlobalKey<SliderDrawerState>();
  final scrollController = ScrollController();
  GlobalKey eventkey = GlobalKey();

  DateTime today = DateTime.now();

  // Future<void> _selectDate(BuildContext context) async {
  //   final DateTime? picked = await showDatePicker(
  //     context: context,
  //     initialDate: DateTime.now(),
  //     firstDate: DateTime(2000),
  //     lastDate: DateTime(2101),
  //   );
  //   if (picked != null && picked != _selectedDate) {
  //     setState(() {
  //       _selectedDate = picked;
  //     });
  //   }
  // }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  Future<void> _submit(BuildContext context) async {
    // if (_field1Controller.text != '' &&
    //     _field2Controller.text != '' &&
    //     _field3Controller.text != '') {
    //   await TaskService(TaskProvider())
    //       .createTask(Tasks(
    //           userName: FirebaseAuth.instance.currentUser!.email!,
    //           eventType: _field1Controller.text,
    //           eventName: _field2Controller.text,
    //           eventDate: DateFormat('dd-MM-yyyy').format(today).toString(),
    //           eventTime: _selectedTime.toString(),
    //           eventLocation: _field3Controller.text))
    //       .then((message) {
    //     if (message.contains('Task created successfully')) {
    //       Fluttertoast.showToast(
    //           msg: message,
    //           timeInSecForIosWeb: 3,
    //           toastLength: Toast.LENGTH_LONG,
    //           gravity: ToastGravity.SNACKBAR,
    //           textColor: Colors.white,
    //           fontSize: 14.0,
    //           webPosition: "center",
    //           webBgColor: "linear-gradient(to left, #252734, #252734)");
    //     } else {
    //       Fluttertoast.showToast(
    //           msg: message,
    //           timeInSecForIosWeb: 3,
    //           toastLength: Toast.LENGTH_LONG,
    //           gravity: ToastGravity.SNACKBAR,
    //           textColor: Colors.white,
    //           fontSize: 14.0,
    //           webPosition: "center",
    //           webBgColor: "linear-gradient(to left, #252734, #252734)");
    //     }
    //   }).whenComplete(() {
    //     _field1Controller.clear();
    //     _field2Controller.clear();
    //     _field3Controller.clear();
    //   });
    // } else {
    //   Fluttertoast.showToast(
    //       msg: "Please fill all fields",
    //       timeInSecForIosWeb: 3,
    //       toastLength: Toast.LENGTH_LONG,
    //       gravity: ToastGravity.SNACKBAR,
    //       textColor: Colors.white,
    //       fontSize: 14.0,
    //       webPosition: "center",
    //       webBgColor: "linear-gradient(to left, #252734, #252734)");
    // }
  }

  void _showDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Enter Details'),
          content: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  TextFormField(
                    controller: _field1Controller,
                    decoration: const InputDecoration(labelText: 'Event Type'),
                  ),
                  TextFormField(
                    controller: _field2Controller,
                    decoration: const InputDecoration(labelText: 'Event Name'),
                  ),
                  TextFormField(
                    controller: _field3Controller,
                    decoration: const InputDecoration(labelText: 'Location'),
                  ),
                  const SizedBox(height: 8.0),
                  // ElevatedButton(
                  //   onPressed: () => _selectDate(context),
                  //   child: const Text('Select Date'),
                  // ),
                  // if (_selectedDate != null)
                  //   Text(
                  //       'Selected date: ${DateFormat.yMd().format(_selectedDate!)}'),
                  // const SizedBox(height: 8.0),
                  ElevatedButton(
                    onPressed: () => _selectTime(context),
                    child: const Text('Select Time'),
                  ),
                  if (_selectedTime != null)
                    Text('Selected time: ${_selectedTime!.format(context)}'),
                ],
              ),
            ),
          ),
          actions: <Widget>[
            ElevatedButton(
              child: const Text('Submit'),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  _submit(context);
                  // Process the entered details
                  Navigator.of(context).pop();
                }
              },
            ),
          ],
        );
      },
    );
  }

  void onDayselect(DateTime day, DateTime focusDay) {
    setState(() {
      today = day;
    });
  }

  void _homeSelected() {
    // print("inside selected");
    setState(() {
      homeSelected = !homeSelected;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, _) {
        taskProvider.filterTasksByDate(today);
        return Scaffold(
          body: SliderDrawer(
            isDraggable: false,
            key: drawerKey,
            animationDuration: 500,
            slider: CustomDrawer(),
            appBar: HomeAppBar(
              drawerKey: drawerKey,
              selectHome: _homeSelected,
              homeSelected: homeSelected,
            ),
            child: homeSelected
                ? Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SingleChildScrollView(
                      controller: scrollController,
                      child: Column(
                        children: [
                          const LandingPage(),

                          // SearchWidget(),
                          const LatestEventPhotosView(),

                          ViewEventGridView(key: eventkey),
                          const SocialMedia(),
                        ],
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        TableCalendar(
                          locale: "en_US",
                          headerStyle: const HeaderStyle(
                            formatButtonVisible: false,
                            titleCentered: true,
                          ),
                          availableGestures: AvailableGestures.all,
                          focusedDay: today,
                          selectedDayPredicate: (day) => isSameDay(day, today),
                          firstDay: DateTime(2022),
                          lastDay: DateTime(2030),
                          onDaySelected: onDayselect,
                          calendarBuilders: CalendarBuilders(
                            defaultBuilder: (context, day, focusedDay) {
                              String days = DateFormat(
                                'dd-MM-yyyy',
                              ).format(day).toString();
                              // print(taskProvider.tasksByDate);
                              // print(days);
                              if (taskProvider.tasksByDate.containsKey(days)) {
                                int count =
                                    taskProvider.tasksByDate[days]!.length;
                                Color backgroundColor;

                                if (count == 0) {
                                  backgroundColor = Colors.white;
                                } else if (count == 1) {
                                  backgroundColor = Colors.green;
                                } else if (count == 2) {
                                  backgroundColor = Colors.orange;
                                } else if (count > 2) {
                                  backgroundColor = Colors.red;
                                } else {
                                  backgroundColor = Colors.transparent;
                                }

                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: backgroundColor,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Text(
                                        day.day.toString(),
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                  ),
                                );
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                        Expanded(
                          // child: Text("Hi"),
                          child: SizedBox(
                            // width: double.infinity,
                            height: 500,
                            child: taskProvider.tasksForDate.isNotEmpty
                                ? ListView.builder(
                                    itemCount: taskProvider.tasksForDate.length,
                                    itemBuilder: (context, index) {
                                      return Dismissible(
                                        direction: DismissDirection.horizontal,
                                        onDismissed: (_) {
                                          // remove task showing
                                        },
                                        key: Key(index.toString()),
                                        background: const Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.delete_outline,
                                              color: Colors.grey,
                                            ),
                                            Text(
                                              "deleteTask",
                                              style: TextStyle(
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                        child: GestureDetector(
                                          onTap: () {
                                            //navigate to task view
                                          },
                                          child: AnimatedContainer(
                                            margin: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 8,
                                            ),
                                            duration: const Duration(
                                              microseconds: 600,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              color: CustomColor.bluePrimary
                                                  .withOpacity(0.1),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.1),
                                                  offset: const Offset(0, 4),
                                                  blurRadius: 10,
                                                ),
                                              ],
                                            ),
                                            child: ListTile(
                                              //title
                                              title: Padding(
                                                padding: const EdgeInsets.only(
                                                  top: 3,
                                                  bottom: 5,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      taskProvider
                                                          .tasksForDate[index]
                                                          .eventType,
                                                      style: const TextStyle(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                    Text(
                                                      taskProvider
                                                          .tasksForDate[index]
                                                          .eventTime
                                                          .replaceAll(
                                                            'TimeOfDay(',
                                                            '',
                                                          )
                                                          .replaceAll(')', ''),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              //tap chcek icon
                                              leading: GestureDetector(
                                                onTap: () {
                                                  //
                                                },
                                                child: AnimatedContainer(
                                                  duration: const Duration(
                                                    milliseconds: 600,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color:
                                                        CustomColor.bluePrimary,
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                      color: Colors.grey,
                                                      width: 0.8,
                                                    ),
                                                  ),
                                                  child: const Icon(
                                                    Icons.check,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),

                                              /// Description of task
                                              subtitle: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    taskProvider
                                                        .tasksForDate[index]
                                                        .userName,
                                                    style: const TextStyle(
                                                      color: Color.fromARGB(
                                                        255,
                                                        164,
                                                        164,
                                                        164,
                                                      ),
                                                      fontWeight:
                                                          FontWeight.w300,
                                                    ),
                                                  ),
                                                  Text(
                                                    taskProvider
                                                        .tasksForDate[index]
                                                        .eventLocation,
                                                    style: const TextStyle(
                                                      color: Color.fromARGB(
                                                        255,
                                                        164,
                                                        164,
                                                        164,
                                                      ),
                                                      fontWeight:
                                                          FontWeight.w300,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  )
                                : const Center(child: Text("No Events")),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
          floatingActionButton: FloatingActionButton.small(
            backgroundColor: CustomColor.blueButton,
            onPressed: _showDialog,
            child: const Icon(Icons.add, color: Colors.white),
          ),
        );
      },
    );
  }
}

class HomeAppBar extends StatefulWidget {
  final GlobalKey<SliderDrawerState> drawerKey;
  final VoidCallback selectHome;
  final bool homeSelected;
  const HomeAppBar({
    super.key,
    required this.drawerKey,
    required this.selectHome,
    this.homeSelected = false,
  });

  @override
  State<HomeAppBar> createState() => _HomeAppBarState();
}

class _HomeAppBarState extends State<HomeAppBar>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  bool isDrawerOpen = false;
  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  /// toggle for drawer and icon aniamtion
  void toggle() {
    setState(() {
      isDrawerOpen = !isDrawerOpen;
      if (isDrawerOpen) {
        controller.forward();
        widget.drawerKey.currentState!.openSlider();
      } else {
        controller.reverse();
        widget.drawerKey.currentState!.closeSlider();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: IconButton(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                icon: AnimatedIcon(
                  icon: AnimatedIcons.menu_close,
                  progress: controller,
                  size: 20,
                ),
                onPressed: toggle,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: GestureDetector(
                onTap: widget.selectHome,
                child: Icon(
                  !widget.homeSelected
                      ? Icons.home_outlined
                      : Icons.calendar_month_outlined,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomDrawer extends StatelessWidget {
  CustomDrawer({super.key});

  /// Icons
  List<IconData> icons = [
    Icons.home,
    Icons.add,
    Icons.person_add,
    Icons.search,
    Icons.bookmark_add,
    Icons.book,
    Icons.person,
    Icons.settings,
    Icons.info_rounded,
    Icons.clear,
  ];

  /// Texts
  List<String> texts = [
    "Home",
    "Add Events",
    "Create Account",
    "View All Events",
    "View Booking",
    "Edit Highlights",
    "Profile",
    "Settings",
    "Details",
    "Logout",
  ];

  @override
  Widget build(BuildContext context) {
    var textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 90),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff4568dc), Color(0xffb06ab3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              // backgroundImage: AssetImage('assets/img/1.png'),
            ),
            const SizedBox(height: 8),
            Text("Akhil", style: textTheme.headlineMedium),
            Text("Photographer", style: textTheme.headlineSmall),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 30, horizontal: 10),
              width: double.infinity,
              height: 600,
              child: ListView.builder(
                itemCount: icons.length,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (ctx, i) {
                  return InkWell(
                    // ignore: avoid_print
                    onTap: () {
                      if (i == 1) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AddEventPage(),
                          ),
                        );
                      } else if (i == 2) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupPage(),
                          ),
                        );
                      } else if (i == 3) {
                        EventProvider eventProvider =
                            Provider.of<EventProvider>(context, listen: false);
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
                      } else if (i == 4) {
                        BookingProvider bookingProvider =
                            Provider.of<BookingProvider>(
                              context,
                              listen: false,
                            );
                        BookingService(bookingProvider).getAllBookings();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ViewAllBookingsMobile(),
                          ),
                        );
                      } else if (i == 8) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const EditHighlightsPage(),
                          ),
                        );
                      } else if (i == 9) {
                        Provider.of<UserProvider>(
                          context,
                          listen: false,
                        ).signOut();
                        Provider.of<EventProvider>(
                          context,
                          listen: false,
                        ).clear();
                      }
                    },
                    child: Container(
                      margin: const EdgeInsets.all(5),
                      child: ListTile(
                        leading: Icon(icons[i], color: Colors.white, size: 30),
                        title: Text(
                          texts[i],
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

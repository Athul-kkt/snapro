import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/firebase_options.dart';
import 'package:snapro/model/userData.dart';
import 'package:snapro/pages/drive_data_fetch.dart';
import 'package:snapro/pages/guest_home_page.dart';
import 'package:snapro/pages/home_page.dart';
import 'package:snapro/pages/landing_page.dart';
import 'package:snapro/services/database_service.dart';
import 'package:snapro/services/highlight_service.dart';
import 'package:snapro/services/user_service.dart';
import 'package:snapro/utils/booking_provider.dart';
import 'package:snapro/utils/cart_provider.dart';
import 'package:snapro/utils/event_provider.dart';
import 'package:snapro/utils/folder_content_provider.dart';
import 'package:snapro/utils/hightlights_provider.dart';
import 'package:snapro/utils/task_provider.dart';
import 'package:snapro/utils/user_provider.dart';
import 'package:snapro/utils/user_type_wrapper.dart';
import 'package:snapro/widgets/mobile/add_event_page.dart';
import 'package:snapro/widgets/mobile/admin_home_page.dart';
import 'package:snapro/widgets/mobile/signup_page.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => EventProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
        ChangeNotifierProvider(create: (_) => HighlightProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => TaskProvider()),
        ChangeNotifierProvider(create: (_) => FolderContentProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var auth = FirebaseAuth.instance;
  bool isLoggedIn = false;
  bool isUserLoggedin = true;

  getHiglights() async {
    HighlightProvider highlightProvider = Provider.of<HighlightProvider>(
      context,
      listen: false,
    );
    // EventProvider eventProvider =
    //     Provider.of<EventProvider>(context, listen: false);
    await HighlightEventService(highlightProvider).getAllHighlights();
    // await DatabaseService(eventProvider).getEventById("anurahul");
  }

  @override
  void initState() {
    getHiglights();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Photo Share',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          primary: CustomColor.bluePrimary,
          seedColor: Colors.white,
        ),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: Consumer<UserProvider>(
        builder: (context, userProvider, _) {
          return
          //  DriveDataFetch();
          // SignupPage();
          // AdminHomePage();
          const UserTypeWrapper();
        },
      ),
    );
  }
}

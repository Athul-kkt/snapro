import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:snapro/model/photographer.dart';
import 'package:snapro/pages/admin_home.dart';
import 'package:snapro/pages/guest_home_page.dart';
import 'package:snapro/pages/home_page.dart';
import 'package:snapro/pages/user_home_page.dart';
import 'package:snapro/services/database_service.dart';
import 'package:snapro/services/task_service.dart';
import 'package:snapro/services/user_service.dart';
import 'package:snapro/utils/cart_provider.dart';
import 'package:snapro/utils/event_provider.dart';
import 'package:snapro/utils/folder_content_provider.dart';
import 'package:snapro/utils/task_provider.dart';
import 'package:snapro/widgets/mobile/admin_home_page.dart';
import 'package:snapro/widgets/mobile/photographer_home.dart';
import 'package:provider/provider.dart';
import 'user_provider.dart';

class UserTypeWrapper extends StatelessWidget {
  const UserTypeWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    preloadEvent() async {
      EventProvider eventProvider = Provider.of<EventProvider>(
        context,
        listen: false,
      );
      await DatabaseService(
        eventProvider,
        Provider.of<FolderContentProvider>(context, listen: false),
      ).getEventById(FirebaseAuth.instance.currentUser!.email!);
    }

    preloadTask() async {
      TaskProvider taskProvider = Provider.of<TaskProvider>(
        context,
        listen: false,
      );
      await TaskService(taskProvider).getAllTask();
    }

    preloadPhotographerTask(Photographer photographer) async {
      print("preloading photographer task");
      print(photographer.name);
      TaskProvider taskProvider = Provider.of<TaskProvider>(
        context,
        listen: false,
      );
      await TaskService(taskProvider).getAllPhotographerTask(photographer);
    }

    loadUserCart() async {
      CartProvider cartProvider = Provider.of<CartProvider>(
        context,
        listen: false,
      );
      await UserService().getAllItemsInAlbum(
        FirebaseAuth.instance.currentUser,
        cartProvider,
      );
    }

    return Consumer<UserProvider>(
      builder: (context, userProvider, _) {
        if (userProvider.userType == 'admin') {
          print("admin selected");
          preloadTask();
          return AdminHomePage();
          //  const HomePage(
          //   loggedin: true,
          //   userLoggedin: false,
          // );
        }
        if (userProvider.userType == 'photographer') {
          print("photographer selected");
          preloadPhotographerTask(userProvider.user);
          return PhotographerHome();
          //  const HomePage(
          //   loggedin: true,
          //   userLoggedin: false,
          // );
        } else if (userProvider.userType == 'user') {
          print("user selected");
          preloadEvent();
          loadUserCart();
          return const UserHomePage();
        } else {
          print("guest selected");

          return const GuestHomePage();
        }
      },
    );
  }
}

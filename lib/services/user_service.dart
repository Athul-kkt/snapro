import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:snapro/model/userData.dart';
import 'package:snapro/constents/database.dart';
import 'package:snapro/utils/cart_provider.dart';

class UserService {
  final _firestore = FirebaseFirestore.instance;

  UserService();

  void getAllUsers() async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection(USER_COLLECTION_REF)
          .get();
      print(querySnapshot.docs.asMap());
      if (querySnapshot.docs.isNotEmpty) {
        List<UserData> users = querySnapshot.docs
            .map((doc) => UserData.fromFirestore(doc))
            .toList();
        users.sort((a, b) {
          // ignore: unnecessary_null_comparison
          if (a.eventDate == null && b.eventDate == null)
            return 0; // or -1 to place nulls at the end
          return b.eventDate.compareTo(a.eventDate);
        });
        for (UserData user in users) {}
      } else {
        print('No users found');
      }
    } catch (e) {
      print('Error fetching users: $e');
    }
  }

  Future<UserData> getUserById(String userId) async {
    try {
      DocumentSnapshot userSnapshot = await _firestore
          .collection('user')
          .doc(userId.toLowerCase())
          .get();

      // Check if the document exists
      if (userSnapshot.exists) {
        // Access the document ID
        // String documentId = eventSnapshot.id;

        // print(eventSnapshot.data().toString());
        // Create an Event object using the Event.fromFirestore factory method
        UserData user = UserData.fromFirestore(userSnapshot);
        print('Event updated successfully');
        // Now you have both the document ID and the Event object
        return user;
      } else {
        return UserData(
          userid: "Document does not exist",
          name: "Document does not exist",
          eventId: "Document does not exist",
          eventDate: "Document does not exist",
        );
      }
    } catch (e) {
      print('Error fetching document: $e');
      return UserData(
        userid: "Error fetching document: $e",
        name: "Error fetching document: $e",
        eventId: "Error fetching document: $e",
        eventDate: "Error fetching document: $e",
      );
    }
  }

  Future<String> createUser(UserData user) async {
    print("inside create user");
    try {
      // Get a reference to the Firestore collection
      DocumentReference users = FirebaseFirestore.instance
          .collection(USER_COLLECTION_REF)
          .doc(user.userid.toLowerCase());

      // Add a new document with an auto-generated ID
      await users.set(user.toMap());

      // Optionally, you can handle success or show a message here
      return 'user created successfully!';
    } catch (e) {
      // Handle errors
      return 'Failed to create user: $e';
      // Optionally, you can throw the error for higher level handling
      // throw e;
    }
  }

  Future<void> updateUser(UserData user) async {
    try {
      // Construct the document reference using the event's ID
      DocumentReference userRef = _firestore
          .collection(BOOKING_COLLECTION_REF)
          .doc(user.userid);

      // Update the document with the new data
      await userRef.update(user.toMap());

      print('booking updated successfully');
    } catch (e) {
      print('Error updating Booking: $e');
    }
  }

  Future<void> saveUserData(
    User? user,
    BuildContext context, {
    String userType = "user",
    Map<String, dynamic>? data,
  }) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      if (userType == "photographer") {
        await firestore.collection('photographer').doc(user?.email).set({
          'uid': user?.uid,
          'name': user?.displayName ?? data?['name'] ?? "No Name",
          'contact': data?['contact'] ?? "No Contact",
          'email': user?.email,
          'location': data?['location'] ?? "No Location",
          'instagramId': data?['instagramId'] ?? "No Instagram ID",
          'youtubeLink': data?['youtubeLink'] ?? "No YouTube Link",
          'createdAt': Timestamp.now(),
          'userType': userType,
          'events': {},
        });
      } else if (userType == "assistant") {
        await firestore.collection('assistant').doc(user?.email).set({
          'uid': user?.uid,
          'name': user?.displayName ?? data?['name'] ?? "No Name",
          'contact': data?['contact'] ?? "No Contact",
          'email': user?.email,
          'location': data?['location'] ?? "No Location",
          'instagramId': data?['instagramId'] ?? "No Instagram ID",
          'createdAt': Timestamp.now(),
          'userType': userType,
          'events': {},
        });
      }
      await firestore.collection('user').doc(user?.email).set({
        'uid': user?.uid,
        'name': user?.displayName ?? data?['name'] ?? "No Name",
        'contact': data?['contact'] ?? "No Contact",
        'email': user?.email,
        'eventId': data?['eventId'] ?? "No Event ID",
        'createdAt': Timestamp.now(),
        'userType': userType,
        'album': {},
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("User saved successfully!")));
    } catch (e) {
      print("failed to save user: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed save user: $e")));
    }
  }

  Future<void> addItemToAlbum(User? user, String item) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      DocumentReference docRef = firestore.collection('user').doc(user?.email);

      await docRef.update({
        'album': FieldValue.arrayUnion([item]),
      });

      print("Item added to album successfully!");
    } catch (e) {
      print("Failed to add item to album: $e");
    }
  }

  Future<void> removeItemFromAlbum(User? user, String item) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      DocumentReference docRef = firestore.collection('user').doc(user?.email);

      await docRef.update({
        'album': FieldValue.arrayRemove([item]),
      });

      print("Item removed from album successfully!");
    } catch (e) {
      print("Failed to remove item from album: $e");
    }
  }

  getAllItemsInAlbum(User? user, CartProvider cartProvider) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      DocumentSnapshot docSnapshot = await firestore
          .collection('user')
          .doc(user?.email)
          .get();

      if (docSnapshot.exists && docSnapshot.data() != null) {
        Map<String, dynamic> data = docSnapshot.data() as Map<String, dynamic>;
        List<String> albumItems = List<String>.from(data['album']);
        for (var item in albumItems) {
          cartProvider.addToCart(item);
        }
      }
    } catch (e) {
      print("Failed to get items from album: $e");
    }
  }
}

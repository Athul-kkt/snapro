import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:snapro/model/assistant.dart';
import 'package:snapro/model/photographer.dart';
import 'package:snapro/model/userData.dart';

class UserProvider with ChangeNotifier {
  String? _userType;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  dynamic _user;

  String? get userType => _userType;
  get user => _user;

  UserProvider() {
    _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  Future<void> _onAuthStateChanged(User? user) async {
    if (user == null) {
      _userType = null;
    } else {
      // Fetch user type from Firestore.
      DocumentSnapshot snapshot = await _firestore
          .collection('user')
          .doc(user.email)
          .get();
      if (snapshot.exists) {
        _userType = snapshot.get('userType');
        if (_userType == 'photographer') {
          _user = Photographer.fromFirestore(snapshot);
        } else if (_userType == 'assistant') {
          _user = Assistant.fromFirestore(snapshot);
        } else if (_userType == 'admin') {
          _userType = 'admin';
        } else {
          _userType = 'user';
          _user = UserData.fromFirestore(snapshot);
        }
      } else {}
    }
    notifyListeners();
  }

  Future<void> manuallyCallAuthStateChanged() async {
    final user = _auth.currentUser;
    await _onAuthStateChanged(user);
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}

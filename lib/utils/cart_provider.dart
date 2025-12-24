import 'dart:async';

import 'package:flutter/material.dart';

class CartProvider with ChangeNotifier {
  bool _isExpanded = false;
  bool _isDownloaded = false;

  Timer? _timer;
  List<String> _cartItems = [];
  List<String> _liked = [];

  bool get isExpanded => _isExpanded;
  bool get idDownloaded => _isDownloaded;
  List<String> get cart => _cartItems;
  List<String> get liked => _liked;

  void toggleExpand() {
    _isExpanded = !_isExpanded;

    notifyListeners();

    if (_isExpanded) {
      _timer?.cancel();
      _timer = Timer(Duration(seconds: 3), () {
        _isExpanded = false;
        notifyListeners();
      });
    }
  }

  void cancelTimer() {
    _timer?.cancel();
  }

  void addToCart(String image) {
    _cartItems.add(image);
    cancelTimer();
    _isExpanded = false;
    notifyListeners();
  }

  void removeFromCart(String image) {
    _cartItems.remove(image);
    cancelTimer();
    _isExpanded = false;
    notifyListeners();
  }

  void addToLiked(String image) {
    _liked.add(image);
    cancelTimer();
    _isExpanded = false;
    notifyListeners();
  }

  void removeFromLiked(String image) {
    _liked.remove(image);
    cancelTimer();
    _isExpanded = false;
    notifyListeners();
  }
}
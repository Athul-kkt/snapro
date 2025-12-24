import 'package:flutter/material.dart';
import 'package:snapro/model/booking.dart';

class BookingProvider extends ChangeNotifier {
  final List<Booking> _bookings = [];

  List<Booking> get booking => _bookings;

  void add(Booking booking) {
    _bookings.add(booking);
    notifyListeners();
  }

  void clear() {
    _bookings.clear();
  }
}

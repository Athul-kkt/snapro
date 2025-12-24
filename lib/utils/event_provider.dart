import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:snapro/model/event.dart';

class EventProvider extends ChangeNotifier {
  final List<Event> _events = [];

  List<Event> get events => _events;

  void add(Event event) {
    _events.add(event);
    notifyListeners();
  }

  void clear() {
    _events.clear();
  }
}

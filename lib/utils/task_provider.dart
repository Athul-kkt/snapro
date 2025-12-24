import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:snapro/model/event.dart';
import 'package:snapro/model/task.dart';

class TaskProvider extends ChangeNotifier {
  final List<Tasks> _tasks = [];
  List<Tasks> _tasksForDate = [];
  final Map<String, List<Tasks>> _tasksByDate = {};
  final List<Event> _eventList = [];
  List<Event> _eventsForDate = [];
  final Map<String, List<Event>> _eventByDate = {};

  List<Event> get eventList => _eventList;
  List<Event> get eventForDate => _eventsForDate;
  Map<String, List<Event>> get eventByDate => _eventByDate;
  List<Tasks> get task => _tasks;
  List<Tasks> get tasksForDate => _tasksForDate;
  Map<String, List<Tasks>> get tasksByDate => _tasksByDate;

  void add(Tasks task) {
    // print("inside the add task:");

    if (_tasksByDate.containsKey(task.eventDate)) {
      _tasksByDate[task.eventDate]!.add(task);
    } else {
      _tasksByDate[task.eventDate] = [task];
    }
    _tasks.add(task);
    notifyListeners();
  }

  void filterTasksByDate(DateTime date) {
    // print("inside the filterTasksByDate: ${date}");
    _tasksForDate = _tasks.where((task) {
      return DateFormat('dd-MM-yyyy').format(date) == task.eventDate;
    }).toList();
    // print(_tasksForDate.length);
    notifyListeners();
  }

  void clear() {
    _tasks.clear();
  }

  void addEvents(Event event) {
    // print("inside the add task:");

    if (_eventByDate.containsKey(event.eventDate)) {
      _eventByDate[event.eventDate]!.add(event);
    } else {
      _eventByDate[event.eventDate!] = [event];
    }
    _eventList.add(event);
    notifyListeners();
  }

  void addAllEvents(List<Event> eventsToAdd) {
    // ()
    for (Event event in eventsToAdd) {
      if (_eventByDate.containsKey(event.eventDate)) {
        _eventByDate[event.eventDate]!.add(event);
      } else {
        _eventByDate[event.eventDate!] = [event];
      }
      _eventList.add(event);
    }
    notifyListeners();
  }

  void filterEventsByDate(DateTime date) {
    // print("inside the filterEventsByDate: ${date}");
    _eventsForDate = _eventList.where((event) {
      return DateFormat('dd-MM-yyyy').format(date) == event.eventDate;
    }).toList();
    // print(_eventsForDate.length);
    notifyListeners();
  }
}

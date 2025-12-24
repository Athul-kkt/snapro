import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:snapro/constents/database.dart';
import 'package:snapro/model/event.dart';
import 'package:snapro/model/photographer.dart';
import 'package:snapro/model/task.dart';
import 'package:snapro/utils/task_provider.dart';

class TaskService {
  final _firestore = FirebaseFirestore.instance;
  final TaskProvider _taskProvider;

  TaskService(this._taskProvider);

  Future<void> getAllTask() async {
    try {
      _taskProvider.clear();
      QuerySnapshot querySnapshot = await _firestore
          .collection(TASK_COLLECTION_REF)
          .get();
      // print(querySnapshot.docs.asMap());
      if (querySnapshot.docs.isNotEmpty) {
        List<Tasks> tasks = querySnapshot.docs
            .map((doc) => Tasks.fromFirestore(doc))
            .toList();
        tasks.sort((a, b) {
          if (a.eventDate == null && b.eventDate == null) return 0;
          if (b.eventDate == null) return -1; // or 1 to place nulls at the end
          if (a.eventDate == null) return 1; // or -1 to place nulls at the end
          return b.eventDate!.compareTo(a.eventDate!);
        });
        for (Tasks task in tasks) {
          _taskProvider.add(task);
        }
      } else {
        print('No task found');
      }
    } catch (e) {
      print('Error fetching tasks: $e');
    }
  }

  Future<String> createTask(Tasks task) async {
    // print("inside create task");
    try {
      // Get a reference to the Firestore collection
      CollectionReference tasks = FirebaseFirestore.instance.collection(
        TASK_COLLECTION_REF,
      );

      // Add a new document with an auto-generated ID
      DocumentReference x = await tasks.add(task.toMap());
      task.taskid = x.id;
      _taskProvider.add(task);
      DateTime date = DateFormat('dd-MM-yyyy').parse(task.eventDate);
      // print(date);
      _taskProvider.filterTasksByDate(date);
      // print(task);
      // Optionally, you can handle success or show a message here
      return 'task created successfully!';
    } catch (e) {
      // Handle errors
      return 'Failed to create task: $e';
      // Optionally, you can throw the error for higher level handling
      // throw e;
    }
  }

  Future<void> updateTask(Tasks task) async {
    try {
      // Construct the document reference using the event's ID
      DocumentReference bookingRef = _firestore
          .collection(TASK_COLLECTION_REF)
          .doc(task.taskid);

      // Update the document with the new data
      await bookingRef.update(task.toMap());

      print('task updated successfully');
    } catch (e) {
      print('Error updating task: $e');
    }
  }

  Future<void> getAllPhotographerTask(Photographer photographer) async {
    try {
      _taskProvider.clear();
      DocumentSnapshot photographerSnapshot = await _firestore
          .collection(PHOTOGRAPHER_COLLECTION_REF)
          .doc(photographer.email!.toLowerCase())
          .get();
      if (photographerSnapshot.exists) {
        Map<String, dynamic> data =
            photographerSnapshot.data() as Map<String, dynamic>;
        if (data.containsKey('events')) {
          Map<String, dynamic> eventsData =
              data['events'] as Map<String, dynamic>;
          List<Event> eventsList = eventsData.values
              .map((event) => Event.fromMap(event))
              .toList();
          _taskProvider.addAllEvents(eventsList);
          // eventsList.sort((a, b) {
          //   if (a.eventDate == null && b.eventDate == null) return 0;
          //   if (b.eventDate == null) {
          //     return -1; // or 1 to place nulls at the end
          //   }
          //   if (a.eventDate == null) {
          //     return 1; // or -1 to place nulls at the end
          //   }
          //   return b.eventDate!.compareTo(a.eventDate!);
          // });
          // print('Events size: ${eventsList.length}');
          // for (Event event in eventsList) {
          //   _taskProvider.addEvents(event);
          // }
        } else {
          print('No events found for this photographer');
        }
      } else {
        print('Photographer document does not exist');
      }
    } catch (e) {
      print('Error fetching tasks: $e');
    }
  }
}

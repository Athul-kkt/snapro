import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:snapro/model/event.dart';
import 'package:snapro/pages/drive_data_fetch.dart';
import 'package:snapro/utils/event_provider.dart';
import 'package:snapro/constents/database.dart';
import 'package:snapro/utils/folder_content_provider.dart';
import 'package:provider/provider.dart';

class DatabaseService {
  final _firestore = FirebaseFirestore.instance;
  late final DocumentReference _eventRef;
  final EventProvider _eventProvider;
  final FolderContentProvider _folderContentProvider;

  DatabaseService(this._eventProvider, this._folderContentProvider);

  void getAllEvents() async {
    try {
      _eventProvider.clear();
      QuerySnapshot querySnapshot = await _firestore
          .collection(EVENT_COLLECTION_REF)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        List<Event> events = querySnapshot.docs
            .map((doc) => Event.fromFirestore(doc))
            .toList();
        events.sort((a, b) {
          if (a.createdOn == null && b.createdOn == null) return 0;
          if (b.createdOn == null) return -1; // or 1 to place nulls at the end
          if (a.createdOn == null) return 1; // or -1 to place nulls at the end
          return b.createdOn!.compareTo(a.createdOn!);
        });
        for (Event event in events) {
          _eventProvider.add(event);
        }
      } else {
        print('No events found');
      }
    } catch (e) {
      print('Error fetching events: $e');
    }
  }

  Future<String> getEventById(String useremail) async {
    try {
      _eventProvider.clear();
      // Fetch the document snapshot for the specified event ID
      DocumentSnapshot userSnapshot = await _firestore
          .collection(USER_COLLECTION_REF)
          .doc(useremail.toLowerCase())
          .get();
      String eventId = '';
      if (userSnapshot.exists) {
        final data = userSnapshot.data();
        eventId = (data != null && data is Map<String, dynamic>)
            ? (data['eventId'] ?? '')
            : '';
        // Fetch the event document using the event ID
      }
      DocumentSnapshot eventSnapshot = await _firestore
          .collection('events')
          .doc(eventId.toLowerCase())
          .get();

      // Check if the document exists
      if (eventSnapshot.exists) {
        // Access the document ID
        // String documentId = eventSnapshot.id;

        // print(eventSnapshot.data().toString());
        // Create an Event object using the Event.fromFirestore factory method
        Event event = Event.fromFirestore(eventSnapshot);
        if (event.folderLink != null && event.folderLink!.isNotEmpty) {
          // Fetch drive contents if folderLink is provided
          await fetchDriveContents(event.folderLink!).then((driveItems) {
            driveItems.sort((a, b) => a.name.compareTo(b.name));
            for (var item in driveItems) {
              _folderContentProvider.addContent(item);
            }
          });
        }

        //print('Event updated successfully');
        // Now you have both the document ID and the Event object
        _eventProvider.add(event);
        return 'Document fetched successfully';
      } else {
        return 'Document does not exist';
      }
    } catch (e) {
      print('Error fetching document: $e');
      return 'Error fetching document: $e';
    }
  }

  Future<void> updateEvent(Event event) async {
    try {
      // Construct the document reference using the event's ID
      _eventRef = _firestore.collection(EVENT_COLLECTION_REF).doc(event.id);

      // Update the document with the new data
      await _eventRef.update(event.toMap());

      print('Event updated successfully');
    } catch (e) {
      print('Error updating event: $e');
    }
  }

  Future<String> createEvent(Event event, String eventId) async {
    try {
      // Construct the document reference with the specified document ID
      _eventRef = _firestore
          .collection(PHOTOGRAPHER_COLLECTION_REF)
          .doc(event.createdBy.toLowerCase());
      print('Event maped successfully');
      // Set the document data
      await _eventRef.set({
        'events': {event.number: event.toMap()},
      }, SetOptions(merge: true));

      if (event.id != null && event.id != '') {
        // Generate a new document ID if not provided
        final DocumentReference eventRef = _firestore
            .collection(EVENT_COLLECTION_REF)
            .doc(event.id!.toLowerCase());
        await _eventRef.update(event.toMap());
      }
      return 'Event created successfully with ID: $eventId';
    } catch (e) {
      return 'Error creating event: $e';
    }
  }

  // Future<String> createBooking(Booking booking) async {
  //   print("inside create booking");
  //   try {
  //     // Get a reference to the Firestore collection
  //     CollectionReference bookings =
  //         FirebaseFirestore.instance.collection('bookings');

  //     // Add a new document with an auto-generated ID
  //     await bookings.add(booking.toMap());

  //     // Optionally, you can handle success or show a message here
  //     return 'Booking created successfully!';
  //   } catch (e) {
  //     // Handle errors
  //     return 'Failed to create booking: $e';
  //     // Optionally, you can throw the error for higher level handling
  //     // throw e;
  //   }
  // }
}

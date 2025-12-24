import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:snapro/model/booking.dart';
import 'package:snapro/utils/booking_provider.dart';
import 'package:snapro/constents/database.dart';

class BookingService {
  final _firestore = FirebaseFirestore.instance;
  final BookingProvider _bookingProvider;

  BookingService(this._bookingProvider);

  void getAllBookings() async {
    try {
      _bookingProvider.clear();
      QuerySnapshot querySnapshot = await _firestore
          .collection(BOOKING_COLLECTION_REF)
          .get();
      print(querySnapshot.docs.asMap());
      if (querySnapshot.docs.isNotEmpty) {
        List<Booking> bookings = querySnapshot.docs
            .map((doc) => Booking.fromFirestore(doc))
            .toList();
        bookings.sort((a, b) {
          if (a.createdOn == null && b.createdOn == null) return 0;
          if (b.createdOn == null) return -1; // or 1 to place nulls at the end
          if (a.createdOn == null) return 1; // or -1 to place nulls at the end
          return b.createdOn!.compareTo(a.createdOn!);
        });
        for (Booking booking in bookings) {
          _bookingProvider.add(booking);
        }
      } else {
        print('No booking found');
      }
    } catch (e) {
      print('Error fetching events: $e');
    }
  }

  Future<String> createBooking(Booking booking) async {
    print("inside create booking");
    try {
      // Get a reference to the Firestore collection
      CollectionReference bookings = FirebaseFirestore.instance.collection(
        BOOKING_COLLECTION_REF,
      );

      // Add a new document with an auto-generated ID
      await bookings.add(booking.toMap());

      // Optionally, you can handle success or show a message here
      return 'Booking created successfully!';
    } catch (e) {
      // Handle errors
      return 'Failed to create booking: $e';
      // Optionally, you can throw the error for higher level handling
      // throw e;
    }
  }

  Future<void> updateBooking(Booking booking) async {
    try {
      // Construct the document reference using the event's ID
      DocumentReference bookingRef = _firestore
          .collection(BOOKING_COLLECTION_REF)
          .doc(booking.id);

      // Update the document with the new data
      await bookingRef.update(booking.toMap());

      print('booking updated successfully');
    } catch (e) {
      print('Error updating Booking: $e');
    }
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:snapro/constents/database.dart';
import 'package:snapro/model/highlights.dart';
import 'package:snapro/utils/hightlights_provider.dart';

class HighlightEventService {
  final _firestore = FirebaseFirestore.instance;
  late final DocumentReference _highlightRef;
  final HighlightProvider _highlightsProvider;

  HighlightEventService(this._highlightsProvider);

  Future<void> getAllHighlights() async {
    try {
      _highlightsProvider.clear();
      QuerySnapshot querySnapshot = await _firestore
          .collection(HIGHLIGHTS_COLLECTION_REF)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        List<Highlight> highlights = querySnapshot.docs
            .map((doc) => Highlight.fromFirestore(doc))
            .toList();

        for (Highlight highlight in highlights) {
          _highlightsProvider.add(highlight);
        }
      } else {
        print('No highlight found');
      }
    } catch (e) {
      print('Error fetching highlight: $e');
    }
  }

  Future<String> updateHighlight(Highlight highlight) async {
    try {
      // Construct the document reference using the event's ID
      _highlightRef = _firestore
          .collection(HIGHLIGHTS_COLLECTION_REF)
          .doc(highlight.id);

      // Update the document with the new data
      await _highlightRef.update(highlight.toMap());

      return ('highlight updated successfully');
    } catch (e) {
      return ('Error updating Highlight: $e');
    }
  }

  Future<String> createhHighlight(
    Highlight highlight,
    String highlightName,
  ) async {
    try {
      // Construct the document reference with the specified document ID
      _highlightRef = _firestore
          .collection(HIGHLIGHTS_COLLECTION_REF)
          .doc(highlightName);
      print('Event maped successfully');
      // Set the document data
      await _highlightRef.set(highlight.toMap());

      return 'Event created successfully with ID: $highlightName';
    } catch (e) {
      return 'Error creating event: $e';
    }
  }
}

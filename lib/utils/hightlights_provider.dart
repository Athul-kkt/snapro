import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:snapro/model/highlights.dart';

class HighlightProvider extends ChangeNotifier {
  final List<Highlight> _highlights = [];
  List<String> _selectedPhotos = [];
  List<String> _highlightPhotos = [];
  late Timer _timer;

  List<Highlight> get highlights => _highlights;
  List<String> get selectedPhotos => _selectedPhotos;
  List<String> get highlightPhotos => _highlightPhotos;

  void add(Highlight highlight) {
    _highlights.add(highlight);
    _highlightPhotos = _highlights[0].photoLinks.values
        .expand((value) => value.split(','))
        .toList();
    _highlightPhotos.shuffle();
    print(_highlightPhotos.length);
    _selectedPhotos = _highlightPhotos.take(15).toList();
    _startTimer();
    notifyListeners();
  }

  void clear() {
    _highlights.clear();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateSinglePhoto();
    });
  }

  void _updateSinglePhoto() {
    final random = Random();
    int randomIndex = random.nextInt(_selectedPhotos.length);
    String newPhoto;
    do {
      newPhoto = _highlightPhotos[random.nextInt(_highlightPhotos.length)];
    } while (_selectedPhotos.contains(newPhoto));
    _selectedPhotos[randomIndex] = newPhoto;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
}

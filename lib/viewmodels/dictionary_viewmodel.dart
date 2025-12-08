import 'package:flutter/material.dart';
import '../services/dictionary_service.dart';

class DictionaryViewModel extends ChangeNotifier {
  final DictionaryService _service = DictionaryService();

  String _result = "";
  bool _isLoading = false;
  String get result => _result;
  bool get isLoading => _isLoading;

  /// Search a word from online dictionary
  Future<void> searchWord(String word) async {
    if (word.isEmpty) return;

    _isLoading = true;
    _result = "";
    notifyListeners();

    try {
      final meaning = await _service.searchWord(word);
      _result = meaning!;
    } catch (e) {
      _result = "Word not found";
    }

    _isLoading = false;
    notifyListeners();
  }
}

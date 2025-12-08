import 'dart:convert';
import 'package:http/http.dart' as http;

class DictionaryService {
  Future<String?> searchWord(String word) async {
    final url = Uri.parse(
      "https://api.dictionaryapi.dev/api/v2/entries/en/$word",
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final meaning = data[0]["meanings"][0]["definitions"][0]["definition"];
      return meaning;
    } else {
      return null;
    }
  }
}

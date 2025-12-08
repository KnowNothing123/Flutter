import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/question.dart';

class QuestionRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Generic fetch by type
  Future<List<Question>> getQuestionsByType(String type, String level) async {
    final snapshot = await _db.collection("questions").doc(type).collection(level).get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return Question(
        id: doc.id,
        questionText: data["text"] ?? "",
        imageUrl: data["imageUrl"],
        options: List<String>.from(data["options"] ?? []),
        correctIndex: data["correctIndex"] ?? 0,
      );
    }).toList();
  }

  /// Random questions by type
  Future<List<Question>> getRandomQuestions(String type, String level, int count) async {
    final all = await getQuestionsByType(type, level);
    all.shuffle();
    return all.take(count).toList();
  }
}

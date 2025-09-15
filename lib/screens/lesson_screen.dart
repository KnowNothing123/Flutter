import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../models/word.dart';

class LessonScreen extends StatefulWidget {
  const LessonScreen({super.key});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  final FlutterTts flutterTts = FlutterTts();

  final List<Word> vocabulary = [
    Word(
      english: "Apple",
      meaning: "Quả táo",
      image: "assets/images/apple.jpg",
    ),
    Word(
      english: "Orange",
      meaning: "Quả cam",
      image: "assets/images/orange.jpg",
    ),
    Word(
      english: "Banana",
      meaning: "Quả chuối",
      image: "assets/images/banana.jpg",
    ),
    Word(english: "Grapes", meaning: "Nho", image: "assets/images/grapes.jpg"),
  ];

  int currentIndex = 0;

  Future<void> _speak(String word) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.speak(word);
  }

  void _nextWord() {
    setState(() {
      currentIndex = (currentIndex + 1) % vocabulary.length;
    });
  }

  void _prevWord() {
    setState(() {
      currentIndex = (currentIndex - 1 + vocabulary.length) % vocabulary.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentWord = vocabulary[currentIndex];

    return Scaffold(
      backgroundColor: Colors.blueGrey[50], // pick any color
      appBar: AppBar(title: const Text("Flashcards"), backgroundColor: Colors.blue, ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Flashcard
            Card(
              color: Colors.white,
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Image.asset(vocabulary[currentIndex].image, height: 150),
                    const SizedBox(height: 10),
                    Text(
                      vocabulary[currentIndex].english,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      vocabulary[currentIndex].meaning,
                      style: const TextStyle(fontSize: 20, color: Colors.grey),
                    ),
                    const SizedBox(height: 20),

                    // Listen button
                    ElevatedButton.icon(
                      onPressed: () => _speak(currentWord.english),
                      icon: const Icon(Icons.volume_up),
                      label: const Text("Listen"),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Navigation buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _prevWord,
                  child: const Text("Previous"),
                ),
                const SizedBox(width: 20),
                ElevatedButton(onPressed: _nextWord, child: const Text("Next")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

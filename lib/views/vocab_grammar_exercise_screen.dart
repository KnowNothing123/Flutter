import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/vocab_exercise_view_model.dart';

class VocabGrammarExerciseScreen extends StatelessWidget {
  final String type;
  final String level;
  const VocabGrammarExerciseScreen({super.key, required this.type, required this.level});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:
          (_) =>
              VocabExerciseViewModel()..loadQuestions(
                type,
                level,
                4,
              ), // load ngay khi mở
      child: Consumer<VocabExerciseViewModel>(
        builder: (context, vm, child) {
          final question = vm.currentQuestion;

          if (question == null) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          return Scaffold(
            appBar: AppBar(
              title: Text("Vocab & Grammar Q${vm.currentIndex + 1}"),
              centerTitle: true,
            ),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Image
                  if (question.imageUrl.isNotEmpty)
                    // ClipRRect(
                    //   borderRadius: BorderRadius.circular(
                    //     12,
                    //   ), // bo góc nếu muốn
                    //   child: Image.network(
                    //     question.imageUrl,
                    //     width: double.infinity,
                    //     height: 200, // có thể tăng giảm
                    //     fit:
                    //         BoxFit
                    //             .cover, // fill hết chiều ngang, cắt bớt nếu cần
                    //     loadingBuilder: (context, child, loadingProgress) {
                    //       if (loadingProgress == null) return child;
                    //       return const Center(
                    //         child: CircularProgressIndicator(),
                    //       );
                    //     },
                    //     errorBuilder: (context, error, stackTrace) {
                    //       return const Center(
                    //         child: Icon(
                    //           Icons.broken_image,
                    //           size: 80,
                    //           color: Colors.grey,
                    //         ),
                    //       );
                    //     },
                    //   ),
                    // ),
                    AspectRatio(
                      aspectRatio: 16 / 9, // hoặc lấy tỉ lệ từ ảnh
                      child: Image.network(
                        question.imageUrl,
                        fit:
                            BoxFit
                                .contain, // hiển thị toàn bộ, có thể có viền trắng
                      ),
                    ),

                  const SizedBox(height: 16),

                  // Question text
                  Text(
                    question.questionText,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Answer options
                  Expanded(
                    child: ListView.builder(
                      itemCount: question.options.length,
                      itemBuilder: (context, index) {
                        final option = question.options[index];
                        final isSelected = vm.selectedIndex == index;
                        final isCorrect =
                            vm.isAnswered && index == question.correctIndex;
                        final isWrong =
                            vm.isAnswered && isSelected && !isCorrect;

                        Color bgColor = Colors.white;
                        if (isCorrect) bgColor = Colors.green;
                        if (isWrong) bgColor = Colors.red;
                        if (isSelected && !vm.isAnswered) {
                          bgColor = Colors.blue.shade100;
                        }

                        return GestureDetector(
                          onTap: () {
                            if (!vm.isAnswered) {
                              vm.selectAnswer(index);
                            }
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: bgColor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Text(
                              "${String.fromCharCode(65 + index)}. $option",
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Next button
                  if (vm.isAnswered)
                    ElevatedButton(
                      onPressed: vm.nextQuestion,
                      child: const Text("Next"),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

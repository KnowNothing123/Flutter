import 'package:flutter/material.dart';
import 'package:flutter_application_1/viewmodels/auth_viewmodel.dart';
import 'package:flutter_application_1/views/exercise_screen.dart';
import 'package:flutter_application_1/views/login_screen.dart';
import 'package:flutter_application_1/views/vocab_grammar_exercise_screen.dart';
import 'package:provider/provider.dart';

Widget buildExerciseCard(
  BuildContext context, {
  required String title,
  required String subtitle,
  required Color color,
  required IconData icon,
  required VoidCallback onTap,
  bool isLocked = false,
}) {
  return GestureDetector(
    onTap: isLocked ? null : onTap, // luôn gọi onTap, không disable
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isLocked ? Colors.grey.shade500 : color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 40),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
          ),
          if (isLocked) const Icon(Icons.lock, color: Colors.white, size: 28),
        ],
      ),
    ),
  );
}

void handleExerciseCardTap(BuildContext context, String unitTitle) {
  final authVM = Provider.of<AuthViewModel>(context, listen: false);
  if (authVM.firebaseUser == null) {
    // ❌ Chưa login
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text("Đăng nhập"),
            content: const Text("Hãy đăng nhập để tiếp tục."),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Hủy"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
                child: const Text("Đăng nhập"),
              ),
            ],
          ),
    );
    // } else if (!isUnlocked) {
    //   // 🔒 Đã login nhưng chưa mua gói
    //   showDialog(
    //     context: context,
    //     builder:
    //         (_) => AlertDialog(
    //           title: const Text("Mua gói"),
    //           content: const Text("Bạn cần mua gói để mở khóa nội dung này."),
    //           actions: [
    //             TextButton(
    //               onPressed: () => Navigator.pop(context),
    //               child: const Text("Để sau"),
    //             ),
    //             ElevatedButton(
    //               onPressed: () {
    //                 Navigator.pop(context);
    //                 Navigator.push(
    //                   context,
    //                   MaterialPageRoute(builder: (_) => const PackageScreen()),
    //                 );
    //               },
    //               child: const Text("Xem gói"),
    //             ),
    //           ],
    //         ),
    //   );
  } else {
    // ✅ Đã login và có gói -> mở màn hình unit
    Navigator.push(context, switch (unitTitle) {
      "TESTUNIT" => MaterialPageRoute(builder: (_) => TestUnitScreen()),
      "VOCABTESTUNIT" => MaterialPageRoute(
        builder: (_) => VocabGrammarExerciseScreen(type: "test1_questions", level: "level1VocabQuestions"),
      ),
      // TODO: Handle this case.
      String() => throw UnimplementedError(),
    });
  }
}

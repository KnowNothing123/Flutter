import 'package:flutter/material.dart';
import 'package:flutter_application_1/viewmodels/auth_viewmodel.dart';
import 'package:flutter_application_1/widgets/card.dart';
import 'package:provider/provider.dart';

class ExerciseScreen extends StatelessWidget {
  const ExerciseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authVM = Provider.of<AuthViewModel>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Chọn Bài Tập"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            buildExerciseCard(
              context,
              title: "BÀI TEST KIỂM TRA TRÌNH ĐỘ",
              subtitle: "Kiểm tra trình độ đầu vào",
              color: Colors.green,
              icon: Icons.balance,
              onTap: () {
                handleExerciseCardTap(context, "TESTUNIT");
              },
              isLocked: (authVM.profile?["testTimes"] ?? 99) == 0,
            ),
            buildExerciseCard(
              context,
              title: "Unit 1",
              subtitle: "Ngữ pháp & Từ vựng",
              color: Colors.blue,
              icon: Icons.star_rate,
              onTap: () {},
              isLocked: true,
            ),
            buildExerciseCard(
              context,
              title: "Unit 2",
              subtitle: "Luyện tập thêm",
              color: Colors.orange,
              icon: Icons.menu_book,
              onTap: () {},
              isLocked: true,
            ),
          ],
        ),
      ),
    );
  }
}

class TestUnitScreen extends StatelessWidget {
  const TestUnitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authVM = Provider.of<AuthViewModel>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Bài kiểm tra đầu vào")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            //_buildOptionCard("Vocab & Grammar", Icons.volcano, Colors.green),
            buildExerciseCard(
              context,
              title: "Vocab & Grammar",
              subtitle: "Từ vựng và ngữ pháp",
              color: Colors.orange,
              icon: Icons.volcano,
              onTap: () {
                handleExerciseCardTap(context, "VOCABTESTUNIT");
              },
              isLocked: (authVM.profile?["vocabLevel"] ?? 99) != 0,
            ),
            _buildOptionCard("Reading", Icons.menu_book, Colors.green),
            _buildOptionCard("Listening", Icons.headphones, Colors.blue),
            _buildOptionCard("Writing", Icons.edit, Colors.orange),
            _buildOptionCard("Speaking", Icons.mic, Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard(String title, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 36),
          const SizedBox(width: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

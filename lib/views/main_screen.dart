import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/account_screen.dart';
import 'package:flutter_application_1/views/exercise_screen.dart';
import 'package:flutter_application_1/views/home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    Center(child: Text("Study Page", style: TextStyle(fontSize: 24))),
    ExerciseScreen(),
    Center(child: Text("Quiz Page", style: TextStyle(fontSize: 24))),
    AccountScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "T-English",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 8, 4, 230),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: Colors.grey, height: 1.0),
        ),
      ),

      // ✅ keep all pages alive
      body: IndexedStack(index: _selectedIndex, children: _screens),

      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(height: 1, thickness: 1, color: Colors.grey),
          BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: "Trang chủ",
              ),
              BottomNavigationBarItem(icon: Icon(Icons.school), label: "Khóa học"),
              BottomNavigationBarItem(
                icon: Icon(Icons.book),
                label: "Bài tập",
              ),
              BottomNavigationBarItem(icon: Icon(Icons.quiz), label: "Quiz"),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Tài khoản",
              ),
            ],
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
          ),
        ],
      ),
    );
  }
}
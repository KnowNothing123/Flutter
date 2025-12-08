import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/court_level.dart';
// import 'package:flutter_application_1/models/study_level.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  bool _isLoading = false;
  // int? _studyLevelId;
  int? _courtLevelId;

  Future<void> _register() async {
    // 🔹 Check password match first
    if (_passwordController.text.trim() !=
        _confirmPasswordController.text.trim()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Mật khẩu không khớp ❌")));
      return;
    }

    setState(() => _isLoading = true);
    try {
      // 1. Create user
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: _emailController.text.trim(),
            password: _passwordController.text.trim(),
          );

      // 2. Update displayName in FirebaseAuth
      await userCredential.user?.updateDisplayName(_nameController.text.trim());
      await userCredential.user?.reload();

      // 3. Save extra info to Firestore
      await FirebaseFirestore.instance
          .collection("users")
          .doc(userCredential.user!.uid)
          .set({
            "name": _nameController.text.trim(),
            "age": int.tryParse(_ageController.text.trim()) ?? 0,
            "email": _emailController.text.trim(),
            "courtLevel": _courtLevelId, // save level id
            "testTimes": 1,
            "vocabLevel": 0,
            "readingLevel": 0,
            "listeningLevel": 0,
            "writingLevel": 0,
            "speakingLevel": 0,
            "createdAt": DateTime.now(),
          });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Tạo tài khoản thành công 🎉")),
        );
        Navigator.pop(context); // back to login
      }
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Lỗi: ${e.message}")));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 8,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Đăng ký tài khoản",
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 24),

                    // Full name
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.person),
                        labelText: "Tên của bạn",
                        border: OutlineInputBorder(),
                      ),
                      validator:
                          (value) =>
                              value == null || value.isEmpty
                                  ? "Tên không được bỏ trống"
                                  : null,
                    ),
                    const SizedBox(height: 16),

                    // Age
                    TextFormField(
                      controller: _ageController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.cake),
                        labelText: "Tuổi",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Tuổi không được để trống";
                        }
                        final age = int.tryParse(value);
                        if (age == null || age <= 0) {
                          return "Vui lòng nhập tuổi hợp lệ";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Email
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.email),
                        labelText: "Email",
                        border: OutlineInputBorder(),
                      ),
                      validator:
                          (value) =>
                              value == null ||
                                      !value.contains("@") ||
                                      !value.contains(".")
                                  ? "Vui lòng nhập email hợp lệ"
                                  : null,
                    ),
                    const SizedBox(height: 16),

                    // Password
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.lock),
                        labelText: "Mật khẩu",
                        border: OutlineInputBorder(),
                      ),
                      validator:
                          (value) =>
                              value != null && value.length < 6
                                  ? "Mật khẩu quá ngắn"
                                  : null,
                    ),
                    const SizedBox(height: 16),

                    // Confirm password
                    TextFormField(
                      controller: _confirmPasswordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.lock_outline),
                        labelText: "Nhập lại mật khẩu",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value != _passwordController.text) {
                          return "Mật khẩu không khớp";
                        }
                        return null;
                      },
                    ),

                    // const SizedBox(height: 16),
                    // DropdownButtonFormField<int>(
                    //   value: _studyLevelId,
                    //   decoration: const InputDecoration(
                    //     prefixIcon: Icon(Icons.school),
                    //     labelText: "Trình độ hiện tại",
                    //     border: OutlineInputBorder(),
                    //   ),
                    //   items:
                    //       studyLevels
                    //           .map(
                    //             (level) => DropdownMenuItem<int>(
                    //               value: level.id,
                    //               child: Text(level.label),
                    //             ),
                    //           )
                    //           .toList(),
                    //   onChanged: (value) {
                    //     setState(() {
                    //       _studyLevelId = value;
                    //     });
                    //   },
                    //   validator:
                    //       (value) =>
                    //           value == null ? "Vui lòng chọn trình độ" : null,
                    // ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<int>(
                      value: _courtLevelId,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.book),
                        labelText: "Mục tiêu / khóa học mong muốn",
                        border: OutlineInputBorder(),
                      ),
                      items:
                          courtLevels
                              .map(
                                (level) => DropdownMenuItem<int>(
                                  value: level.id,
                                  child: Text(level.label),
                                ),
                              )
                              .toList(),
                      onChanged: (value) {
                        setState(() {
                          _courtLevelId = value;
                        });
                      },
                      validator:
                          (value) =>
                              value == null ? "Vui lòng chọn khóa học" : null,
                    ),

                    const SizedBox(height: 24),
                    _isLoading
                        ? const CircularProgressIndicator()
                        : SizedBox(
                          //Register button
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                _register();
                              }
                            },
                            child: const Text("Đăng ký"),
                          ),
                        ),

                    const SizedBox(height: 16),

                    // Back to login link
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context); // go back to Login
                      },
                      child: const Text(
                        "Nếu đã có tài khoản? Quay trở lại màn hình đăng nhập",
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

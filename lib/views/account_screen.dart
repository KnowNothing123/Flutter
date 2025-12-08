import 'package:flutter/material.dart';
import 'package:flutter_application_1/viewmodels/auth_viewmodel.dart';
import 'package:flutter_application_1/views/login_screen.dart';
import 'package:provider/provider.dart';

const String version = "0.0.0.1";

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  // final _usernameController = TextEditingController();
  // final _passwordController = TextEditingController();
  bool _isDarkMode = false;
  bool _isReminderOn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      // appBar: AppBar(title: const Text("Tài khoản"), centerTitle: true),
      body: ListView(
        children: [
          // 👤 Account card with real-time data
          buildAccountCard(),
          const Divider(),
          // Cài đặt Section
          Container(
            color: Colors.grey.shade200,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: const Text(
              "Cài đặt",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          // Các mục cài đặt
          _buildSettingItem(Icons.sync, "Đồng bộ", color: Colors.grey),
          _buildSettingItem(Icons.language, "Ngôn ngữ", color: Colors.green),
          _buildSettingItem(Icons.school, "Trình độ", color: Colors.orange),
          _buildSettingItem(Icons.flag, "Mục tiêu", color: Colors.teal),
          _buildSettingItem(Icons.apps, "Các chủ đề", color: Colors.blue),

          Container(
            //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: SwitchListTile(
              title: const Text("Chế độ ban đêm"),
              value: _isDarkMode,
              onChanged: (val) {
                setState(() {
                  _isDarkMode = val;
                });
              },
              secondary: const Icon(
                Icons.nightlight_round,
                color: Colors.purple,
              ),
            ),
          ),

          Container(
            //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: SwitchListTile(
              title: const Text("Nhắc nhở"),
              value: _isReminderOn,
              onChanged: (val) {
                setState(() {
                  _isReminderOn = val;
                });
              },
              secondary: const Icon(Icons.alarm, color: Colors.red),
            ),
          ),

          // Liên hệ Section
          Container(
            color: Colors.grey.shade200,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: const Text(
              "Liên hệ",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          // Contact items
          _buildSettingItem(Icons.email, "Facebook page", color: Colors.orange),
          _buildSettingItem(
            Icons.thumb_up,
            "Vote ủng hộ team",
            color: Colors.blue,
          ),
          _buildSettingItem(Icons.chat, "Góp ý", color: Colors.teal),
          _buildSettingItem(
            Icons.share,
            "Chia sẻ với bạn bè",
            color: Colors.green,
          ),

          // Thông tin khác Section
          Container(
            color: Colors.grey.shade200,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: const Text(
              "Thông tin khác",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          // Contact items
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(Icons.perm_device_info, color: Colors.amber),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    "Phiên bản",
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                const Text(version),
              ],
            ),
          ),
          _buildSettingItem(
            Icons.perm_device_info,
            "Quyền riêng tư",
            color: Colors.amber,
          ),
          _buildSettingItem(
            Icons.perm_device_info,
            "Điều khoản sử dụng",
            color: Colors.amber,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem(
    IconData icon,
    String title, {
    Color color = Colors.grey,
  }) {
    return Container(
      //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white, // ✅ background white
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 16),
          Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    );
  }

  // Place this inside your State class
  Widget buildAccountCard() {
    // 1) Listen to auth state so card rebuilds on login/logout
    final authVM = Provider.of<AuthViewModel>(context);
    //authVM.signOut();
    if (authVM.firebaseUser == null) {
      // Not logged in → show login card
      return _buildLoginCard();
    }

    final profile = authVM.profile;
    if (profile == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return _buildProfileCard(
      profile["name"] ?? "No name",
      profile["age"]?.toString(),
      profile["email"] ?? "",
      context,
    );

    // return StreamBuilder<User?>(
    //   stream: FirebaseAuth.instance.authStateChanges(),
    //   builder: (context, authSnapshot) {
    //     // While auth state loads return a small placeholder card so layout remains stable
    //     if (authSnapshot.connectionState == ConnectionState.waiting) {
    //       return _buildPlaceholderCard();
    //     }

    //     final user = authSnapshot.data;
    //     if (user == null) {
    //       // Not logged in -> show login card
    //       return _buildLoginCard();
    //     }

    //     // 2) Logged in -> listen to user's Firestore doc for realtime updates
    //     return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
    //       stream:
    //           FirebaseFirestore.instance
    //               .collection('users')
    //               .doc(user.uid)
    //               .snapshots(),
    //       builder: (context, userSnap) {
    //         if (userSnap.connectionState == ConnectionState.waiting) {
    //           return _buildLoadingCard(); // small loader card
    //         }
    //         if (userSnap.hasError) {
    //           return _buildErrorCard("Lỗi tải dữ liệu người dùng");
    //         }

    //         final doc = userSnap.data;
    //         if (doc == null || !doc.exists) {
    //           // Firestore doc missing -> fall back to FirebaseAuth displayName/email
    //           final display = user.displayName ?? user.email ?? "Người dùng";
    //           return _buildProfileCard(display, null, user.email ?? "");
    //         }

    //         final data = doc.data()!;
    //         final name =
    //             (data['name'] as String?) ??
    //             user.displayName ??
    //             user.email ??
    //             "Người dùng";
    //         final age = data['age']?.toString() ?? "—";
    //         final email = (data['email'] as String?) ?? user.email ?? "";

    //         return _buildProfileCard(name, age, email);
    //       },
    //     );
    //   },
    // );
  }

  /// UI helpers (keep styles consistent with your current UI):
  Widget _buildLoginCard() {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: const [
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, size: 32, color: Colors.white),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                "Đăng nhập",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholderCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4),
        ],
      ),
      child: Row(
        children: const [
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white),
          ),
          SizedBox(width: 16),
          Expanded(child: SizedBox(height: 20)), // preserve layout
          SizedBox(width: 16, child: CircularProgressIndicator()),
        ],
      ),
    );
  }

  Widget _buildLoadingCard() {
    // similar to placeholder but indicates loading
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4),
        ],
      ),
      child: Row(
        children: const [
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white),
          ),
          SizedBox(width: 16),
          Expanded(child: SizedBox(height: 20)),
          SizedBox(width: 16, child: CircularProgressIndicator()),
        ],
      ),
    );
  }

  Widget _buildErrorCard(String message) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4),
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundColor: Colors.red,
            child: Icon(Icons.error, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(child: Text(message)),
        ],
      ),
    );
  }

  Widget _buildProfileCard(
    String name,
    String? age,
    String email,
    BuildContext context,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundColor: Colors.blue,
            child: Icon(Icons.person, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hello, $name",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text("Tuổi: ${age ?? '—'}"),
                Text(email, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.red),
            onPressed: () async {
              final shouldLogout = await showDialog<bool>(
                context: context,
                builder:
                    (ctx) => AlertDialog(
                      title: const Text("Đăng xuất"),
                      content: const Text(
                        "Bạn có chắc chắn muốn đăng xuất không?",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(false),
                          child: const Text("Hủy"),
                        ),
                        FilledButton(
                          onPressed: () => Navigator.of(ctx).pop(true),
                          child: const Text("Đăng xuất"),
                        ),
                      ],
                    ),
              );
              if (shouldLogout == true) {
                final authVM = Provider.of<AuthViewModel>(
                  context,
                  listen: false,
                );
                await authVM.signOut();
              }
            },
          ),
        ],
      ),
    );
  }
}

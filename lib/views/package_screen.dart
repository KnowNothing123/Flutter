import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/purchase_screen.dart';

class PackageScreen extends StatelessWidget {
  const PackageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chọn gói học")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildPackageCard("Dùng thử", "100.000đ / 1 tháng", context),
          _buildPackageCard("6 tháng", "200.000đ", context),
          _buildPackageCard("12 tháng", "350.000đ", context),
        ],
      ),
    );
  }

  Widget _buildPackageCard(String title, String price, BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(price),
        trailing: ElevatedButton(
          onPressed: () {
            // TODO: Thanh toán / cập nhật Firestore user.isPremium = true
            Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PurchaseScreen()),
              );
          },
          child: const Text("Mua"),
        ),
      ),
    );
  }
}

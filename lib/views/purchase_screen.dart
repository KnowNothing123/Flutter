import 'package:flutter/material.dart';
import 'package:flutter_application_1/viewmodels/auth_viewmodel.dart';
import 'package:provider/provider.dart';

class PurchaseScreen extends StatelessWidget {
  const PurchaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chọn gói học")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            "Chỗ này thanh toán chưa tích hợp, bấm nút Đã thanh toán coi như ok rồi",
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Hủy"),
          ),
          ElevatedButton(
            onPressed: () {
              //update du lieu database cho user da thanh toan       
              final authVM = Provider.of<AuthViewModel>(context, listen: false);
              String? oldPackage = authVM.profile?["package"];
              oldPackage ??= "";
              authVM.purchase("$oldPackage 1daytrial,");
              Navigator.pop(context);
            },
            child: const Text("Đã thanh toán"),
          ),
        ],
      ),
    );
  }
}

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthViewModel extends ChangeNotifier {
  User? _firebaseUser;
  Map<String, dynamic>? _profile;
  StreamSubscription<DocumentSnapshot>? _profileSub;

  User? get firebaseUser => _firebaseUser;
  Map<String, dynamic>? get profile => _profile;

  AuthViewModel() {
    FirebaseAuth.instance.authStateChanges().listen((user) {
      _firebaseUser = user;
      _profile = null;
      _profileSub?.cancel();

      if (user != null) {
        // Subscribe to Firestore profile
        _profileSub = FirebaseFirestore.instance
            .collection("users")
            .doc(user.uid)
            .snapshots()
            .listen((doc) {
              _profile = doc.data();
              notifyListeners();
            });
      } else {
        notifyListeners();
      }
    });
  }

  /// Update bất kỳ dữ liệu nào của user
  Future<void> updateUserData(Map<String, dynamic> data) async {
    if (_firebaseUser == null) return;

    try {
      await FirebaseFirestore.instance
          .collection("users")
          .doc(_firebaseUser!.uid)
          .set(
            data,
            SetOptions(merge: true), // merge để không ghi đè toàn bộ document
          );
    } catch (e) {
      debugPrint("Error updating user data: $e");
    }
  }

  /// Ví dụ hàm purchase gọi lại updateUserData
  Future<void> purchase(String package) async {
    await updateUserData({"package": package.trim()});
  }

  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
    _profile = null;
    await _profileSub?.cancel();
    _profileSub = null;
    notifyListeners();
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/user_model.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final UserModel user = Get.arguments;

    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: Text(
          "Welcome, ${user.firstname} ${user.lastname}\nEmail: ${user.email}",
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

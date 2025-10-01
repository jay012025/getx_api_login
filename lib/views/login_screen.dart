import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/login_controller.dart';

class LoginScreen extends StatelessWidget {
  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: controller.firstnameController,
                decoration: const InputDecoration(labelText: "Firstname"),
              ),
              TextField(
                controller: controller.lastnameController,
                decoration: const InputDecoration(labelText: "Lastname"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: controller.login,
                child: const Text("Login"),
              ),
            ],
          ),
        );
      }),
    );
  }
}

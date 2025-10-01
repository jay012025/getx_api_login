import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class LoginController extends GetxController {
  final firstnameController = TextEditingController();
  final lastnameController = TextEditingController();
  final RxList<UserModel> users = <UserModel>[].obs;
  final RxBool isLoading = false.obs;

  final ApiService _apiService = ApiService();

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    try {
      isLoading.value = true;
      final result = await _apiService.fetchUsers();
      users.assignAll(result);
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch users");
    } finally {
      isLoading.value = false;
    }
  }

  void login() {
    final fname = firstnameController.text.trim();
    final lname = lastnameController.text.trim();

    final user = users.firstWhereOrNull(
          (u) => u.firstname == fname && u.lastname == lname,
    );

    if (user != null) {
      Get.snackbar("Success", "Welcome ${user.firstname} ${user.lastname}");
      Get.offAllNamed("/home", arguments: user);
    } else {
      Get.snackbar("Login Failed", "Invalid firstname or lastname");
    }
  }
}

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Services/auth_service.dart';
class LoginController extends GetxController{
  final TextEditingController emailController=TextEditingController();
  final TextEditingController passwordController=TextEditingController();
  final AuthService authService=AuthService();
  final TextEditingController confPasswordController=TextEditingController();
  RxString email="".obs;
  Future<void> login() async {

    String? token = await authService.login(
      email: emailController.text,
      password: passwordController.text,
    );

    if(token!="") {
      email.value=emailController.text;
      clearFields();
      Get.offNamed("/home");

    } else {

      Get.snackbar("Invalid Credentials" , "Check the password");

    }
  }
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove("token");
    Get.offAllNamed("/login");
  }
  void clearFields()
  {
    emailController.clear();
    passwordController.clear();
    confPasswordController.clear();
  }
  Future<void> register() async {

    bool success = await authService.register(
      email: emailController.text,
      password: passwordController.text,
    );

    if(success) {
      email.value=emailController.text;
      clearFields();
      Get.offAllNamed("/home");

    } else {

      Get.snackbar("Already Registered" , "");

    }
  }

}
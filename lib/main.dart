import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:todo_app/view/helper_page1.dart';
import 'Controller/login_controller.dart';
import 'Services/AppRoutes.dart';
void main() {
  Get.put(LoginController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HelperPage1(),
      getPages: AppRoutes.routes,
    );
  }
}


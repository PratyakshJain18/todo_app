import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/login_controller.dart';
import 'login_page.dart';
class RegisterPage extends GetView {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller=Get.find<LoginController>();
    return Scaffold(
      backgroundColor: const Color.fromRGBO(18, 18, 18, 1),
      appBar: AppBar(backgroundColor: const Color.fromRGBO(18, 18, 18, 1)),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: Text(
                    "Register",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Text("Email", style: TextStyle(color: Colors.grey)),

                SizedBox(height: 10),
                TextField(
                  style: TextStyle(color: Colors.white),
                  controller: controller.emailController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'example@gmail.com',
                  ),
                ),
                const SizedBox(height: 20),
                Text("Password", style: TextStyle(color: Colors.grey)),
                SizedBox(height: 10),
                TextField(
                  controller: controller.passwordController,
                  obscureText: true,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20,),
                Text("Confirm Password", style: TextStyle(color: Colors.grey)),
                SizedBox(height: 10),
                TextField(
                  controller: controller.confPasswordController,
                  obscureText: true,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 40),
                InkWell(
                  onTap: () async {
                    await controller.register();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(76, 76, 124, 1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    height: 50,
                    width: MediaQuery.of(context).size.width,
                    child: Center(
                      child: Text("Register", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                const Divider(
                  height: 20,
                  thickness: 2,
                  indent: 20,
                  endIndent: 20,
                  color: Colors.grey,
                ),
                SizedBox(height: 20,),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.deepPurple),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  height: 50,
                  width: MediaQuery.of(context).size.width,
                  child: Center(
                    child: Text("Register With Google", style: TextStyle(color: Colors.white)),
                  ),
                ),
                const SizedBox(height: 20,),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.deepPurple),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  height: 50,
                  width: MediaQuery.of(context).size.width,
                  child: Center(
                    child: Text("Register with Appe", style: TextStyle(color: Colors.white)),
                  ),
                ),
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account?" , style: TextStyle(color: Colors.grey),),
                    InkWell(
                      onTap: (){Get.to(LoginPage());},
                      child: Text("Login" ,style: TextStyle(color: Colors.white),),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

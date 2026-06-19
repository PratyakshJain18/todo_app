import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo_app/view/register_page.dart';

import 'login_page.dart';

class HelperPage4 extends StatelessWidget {
  const HelperPage4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(18, 18, 18, 1),
      appBar: AppBar(
          backgroundColor: Color.fromRGBO(18, 18, 18, 1)
      ),
      body: Padding(
        padding: const EdgeInsets.only(top:30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Center(child: Text("Welcome to UpTodo" , style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold ,fontSize: 30),),),
                SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.only(right: 40,left: 40),
                  child: Center(child: Text("Please login to your account or create new account to continue" ,style: TextStyle(color: Colors.grey),textAlign: TextAlign.center),),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right:20.0,left:20 , bottom: 30),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      Get.to(LoginPage());
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color.fromRGBO(76, 76, 124, 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      height: 50,
                      width: MediaQuery.of(context).size.width,
                      child: Center(
                        child: Text("LOGIN", style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  SizedBox(height: 30,),
                  InkWell(
                    onTap: ()
                    {
                      Get.to(RegisterPage());
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.deepPurple),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      height: 50,
                      width: MediaQuery.of(context).size.width,
                      child: Center(
                        child: Text("CREATE ACCOUNT", style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}

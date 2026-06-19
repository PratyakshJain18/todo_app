import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Controller/login_controller.dart';

class Drawer1 extends StatelessWidget {
  const Drawer1({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller=Get.find<LoginController>();
    return Drawer(

      backgroundColor: Color.fromRGBO(54, 54, 54, 1),
      child: ListView(
        children: [
          DrawerHeader(child: Text("My App" , style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold , color: Colors.white),)),
          ListTile(title: Text("\u2022  Settings" , style: TextStyle(color:Colors.white),),),
          ListTile(title: Text("\u2022  Home Page" , style: TextStyle(color:Colors.white),),),
          ListTile(title: Text("\u2022  About Us" , style: TextStyle(color:Colors.white),),),
          InkWell(
              onTap: () async
              {
                await controller.logout();
              },
              child: ListTile(title: Text("\u2022  LogOut" , style: TextStyle(color:Colors.white),),))
        ],
      ),
    );
  }
}

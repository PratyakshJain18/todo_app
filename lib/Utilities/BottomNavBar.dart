import 'package:flutter/material.dart';
import '../Controller/login_controller.dart';
import '../view/profile_page.dart';
import 'Calendar.dart';
import 'package:get/get.dart';
class BottomNavBar extends StatelessWidget {
  BottomNavBar({super.key});
  final LoginController loginController=Get.find<LoginController>();
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white,
      backgroundColor: Color.fromRGBO(54, 54, 54, 1),
      type: BottomNavigationBarType.fixed,
      items: [
        BottomNavigationBarItem(

          icon: Icon(Icons.home, color: Colors.white,), label: "Index" ,),
        BottomNavigationBarItem(
          icon: InkWell(
              onTap: () async{
                final pickedDate = await showCustomDatePicker(context);
              },
              child: Icon(Icons.calendar_month,color: Colors.white)),
          label: "Calendar",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.lock_clock,color: Colors.white), label: "Focus"),
        BottomNavigationBarItem(icon: InkWell(
            onTap: (){Get.to(ProfilePage(name: loginController.email.value,));},
            child: Icon(Icons.person,color: Colors.white)), label: "Profile"),
      ],
    );
  }
}

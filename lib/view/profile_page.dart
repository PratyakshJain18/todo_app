import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo_app/view/settings_page.dart';
import '../Controller/login_controller.dart';
import '../Utilities/profile_tile.dart';
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key ,  this.name});
  final String? name;
  @override
  Widget build(BuildContext context) {
    final LoginController loginController=Get.find<LoginController>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color.fromRGBO(18,18,18,1),
        title: Text("Profile", style: TextStyle(color: Colors.white),),
      ),
      backgroundColor: Color.fromRGBO(18,18,18,1),
      body: Column(
        children: [
          Center(child: CircleAvatar(radius: 35, child: Text(name?.substring(0,1)??"?"
          ), ),),
          const SizedBox(height: 10,),
          Center(child: Text(name?.substring(0,name?.indexOf('@'))??"Martha Hays" ,style: TextStyle(color: Colors.white , fontSize: 20)),),
          const SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.only(left:20.0,right:20),
            child: Row(
              mainAxisAlignment:MainAxisAlignment.spaceEvenly ,
              children: [
                Container(

                  width: 125,
                  height: 50,
                  decoration: BoxDecoration(
                      color: Color.fromRGBO(54,54,54,1),
                      borderRadius: BorderRadius.circular(5)
                  ),
                  child: Center(child: Text("10 Tasks Left",  style: TextStyle(color: Colors.white),)),
                ),
                Container(
                  decoration: BoxDecoration(
                      color: Color.fromRGBO(54,54,54,1),
                      borderRadius: BorderRadius.circular(5)
                  ),
                  width: 125,
                  height: 50,
                  child: Center(child: Text("10 Tasks Done" , style: TextStyle(color: Colors.white),)),
                )
              ],
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left:20.0),
            child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Settings" , style: TextStyle(color: Colors.white),)),
          ),
          InkWell(
              onTap: (){
                Get.to(SettingsPage());

              },
              child: ProfileTile(icon: Icons.settings, title:"App Settings")),
          const SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.only(left:20.0),
            child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Account" , style: TextStyle(color: Colors.white),)),
          ),
          ProfileTile(icon: Icons.person, title: "Change Account Name"),
          ProfileTile(icon: Icons.key, title: "Change Account Password"),
          ProfileTile(icon: Icons.camera_alt, title: "Change Account Picture"),
          Padding(
            padding: const EdgeInsets.only(left:20.0),
            child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Uptodo" , style: TextStyle(color: Colors.white),)),
          ),
          ProfileTile(icon: Icons.info, title: "FAQ"),
          ProfileTile(icon: Icons.electric_bolt, title: "Help and Feedback"),

          InkWell(
              onTap:() async{
                await loginController.logout();
              },
              child: ProfileTile(icon: Icons.logout_outlined, title: "Log out"))
        ],
      ),
    );
  }
}

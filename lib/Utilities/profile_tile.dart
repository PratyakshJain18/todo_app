import 'package:flutter/material.dart';
class ProfileTile extends StatelessWidget {
  const ProfileTile({super.key , required this.icon,required this.title});
  final IconData icon;
  final String title;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon , color: Colors.white,),
      title: Text(title , style: TextStyle(color: Colors.white ,letterSpacing: 0.1),),
      trailing: Icon(Icons.arrow_forward_ios , color: Colors.white,),
    );
  }
}

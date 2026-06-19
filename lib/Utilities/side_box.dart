import 'package:flutter/material.dart';
class SideBox extends StatelessWidget {
  const SideBox({super.key , required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right:8.0),
      child: Container(
          height: 40,
          width: 100,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Color.fromRGBO(68, 68, 68, 1)
          ),
          child: Center(child: Text(text , style: TextStyle(color:Colors.white),))),
    );
  }
}

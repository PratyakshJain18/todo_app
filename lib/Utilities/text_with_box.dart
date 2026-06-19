import 'package:flutter/material.dart';
import 'package:todo_app/Utilities/side_box.dart';

class TextWithBox extends StatelessWidget {
  const TextWithBox({super.key , required this.outText,required this.inText});
  final String outText;
  final String inText;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(outText , style: TextStyle(color: Colors.white),),
        SideBox(text: inText??" ")
      ],
    );

  }
}

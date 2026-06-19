import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'helper_page2.dart';
import 'helper_page4.dart';
class HelperPage3 extends StatelessWidget {
  const HelperPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(18, 18, 18, 1),
      ),
      backgroundColor: Color.fromRGBO(18,18,18,1),
      body: Column(
        children: [
          Center(child: Image.asset("assets/helper3.png")),
          SizedBox(height: 40,),
          const Divider(
            height: 20,
            thickness: 2,
            indent: 20,
            endIndent: 20,
            color: Colors.grey,
          ),
          SizedBox(height: 30,),
          Center(child: Text("Organize your tasks" , style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold ,fontSize: 30),),),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.only(right: 40,left: 40),
            child: Center(child: Text("You can organize your daily tasks by adding your tasks into separate categories" ,style: TextStyle(color: Colors.white),textAlign: TextAlign.center),),
          ),
          SizedBox(height: 80,),
          Padding(
            padding: const EdgeInsets.only(left:20.0,right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                    onTap:(){
                      Get.to(HelperPage2());
                    },
                    child: Text("BACK" , style: TextStyle(color:Colors.grey),)),
                InkWell(
                  onTap: ()
                  {
                    Get.to(HelperPage4());
                  },
                  child: Container(
                    height: 40,
                    width: 80,

                    decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        borderRadius: BorderRadius.circular(6)
                    ),
                    child: Center(child: Text("NEXT" ,style: TextStyle(color: Colors.white ), )),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

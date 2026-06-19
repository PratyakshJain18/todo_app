import 'package:flutter/material.dart';
import 'package:todo_app/Utilities/category_bottom_sheet.dart';

class CustomListTile extends StatelessWidget {
  final String title;
  final bool initialDone;
  final String description;
  final String category;
  final Function(bool?) onChanged;
  final int priority;
   CustomListTile({
    super.key,
    required this.title,
    required this.initialDone,
    required this.description,
    required this.category,
    required this.onChanged,
     required this.priority
  });

  final CategoryBottomSheet sheet=CategoryBottomSheet();

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: initialDone,
        onChanged: onChanged,
      ),

      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
        ),
      ),

      subtitle: Text(
        description,
        style: const TextStyle(
          color: Colors.white,
        ),
      ),

      trailing: Padding(
        padding: const EdgeInsets.only(top:10.0),
        child: Row(
          mainAxisSize: MainAxisSize.min  ,
          children: [
            Container(
              width: 80,
              height: 30,

              decoration: BoxDecoration(
                color: sheet.getCategoryColor(category),
                borderRadius: BorderRadius.circular(5),
              ),

              child: Center(
                child: Text(
                  category,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 20,),
            Container(
              width: 60,
              height: 30,

              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(5),
              ),

              child: Center(
                child: Text(
                  priority.toString(),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      tileColor: const Color.fromRGBO(
        54,
        54,
        54,
        1,
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    );
  }
}
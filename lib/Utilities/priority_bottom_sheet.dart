import 'package:flutter/material.dart';
import 'package:get/get.dart';
class PriorityBottomSheet extends StatefulWidget {
  const PriorityBottomSheet({super.key});

  @override
  State<PriorityBottomSheet> createState() =>
      _PriorityBottomSheetState();
}

class _PriorityBottomSheetState
    extends State<PriorityBottomSheet> {

  int selectedPriority = 1;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      itemCount: 10,
      itemBuilder: (context, index) {
        final priority = index + 1;

        return InkWell(
          onTap: () {
            setState(() {
              selectedPriority = priority;
            });
            Get.back(result:priority);
          },
          child: Container(
            decoration: BoxDecoration(
              color: selectedPriority == priority
                  ? Colors.deepPurple
                  : Colors.grey[800],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.flag_outlined,
                  color: Colors.white,
                ),
                const SizedBox(height: 5),
                Text(
                  "$priority",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        );
      }, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 4,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1,
    ),
    );
  }
}
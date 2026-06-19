import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryBottomSheet extends StatelessWidget {
  CategoryBottomSheet({super.key});
  Color getCategoryColor(String categoryName) {
    try {
      final category = categories.firstWhere(
            (e) => e["name"] == categoryName,
      );

      return category["color"] as Color;
    } catch (_) {
      return Colors.grey;
    }
  }
  final List<Map<String, dynamic>> categories = [
    {
      "name": "Grocery",
      "icon": Icons.bakery_dining_outlined,
      "color": const Color(0xFFB7EA6B),
      "iconColor": Colors.green,
    },
    {
      "name": "Work",
      "icon": Icons.work_outline,
      "color": const Color(0xFFF58D74),
      "iconColor": Colors.brown,
    },
    {
      "name": "Sport",
      "icon": Icons.fitness_center,
      "color": const Color(0xFF83F0F0),
      "iconColor": Colors.green,
    },
    {
      "name": "Design",
      "icon": Icons.category_outlined,
      "color": const Color(0xFF7BE7C9),
      "iconColor": Colors.teal,
    },
    {
      "name": "University",
      "icon": Icons.school_outlined,
      "color": const Color(0xFF7892F5),
      "iconColor": Colors.indigo,
    },
    {
      "name": "Social",
      "icon": Icons.campaign_outlined,
      "color": const Color(0xFFE670D8),
      "iconColor": Colors.purple,
    },
    {
      "name": "Music",
      "icon": Icons.music_note,
      "color": const Color(0xFFE276E7),
      "iconColor": Colors.purple,
    },
    {
      "name": "Health",
      "icon": Icons.favorite_outline,
      "color": const Color(0xFF72F19A),
      "iconColor": Colors.teal,
    },
    {
      "name": "Movie",
      "icon": Icons.videocam_outlined,
      "color": const Color(0xFF7EC6F1),
      "iconColor": Colors.blue,
    },
    {
      "name": "Home",
      "icon": Icons.home_outlined,
      "color": const Color(0xFFF3C56E),
      "iconColor": Colors.orange,
    },
    {
      "name": "Create New",
      "icon": Icons.add,
      "color": const Color(0xFF7EF0C8),
      "iconColor": Colors.green,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * 0.65,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xFF2E2E2E),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          const Text(
            "Choose Category",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Divider(color: Colors.grey),

          const SizedBox(height: 10),

          Expanded(
            child: GridView.builder(
              itemCount: categories.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];

                return InkWell(
                  onTap: () {
                    Get.back(result: category["name"]);
                  },
                  child: Column(
                    children: [
                      Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          color: category["color"],
                          borderRadius:
                          BorderRadius.circular(12),
                        ),
                        child: Icon(
                          category["icon"],
                          color: category["iconColor"],
                          size: 35,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        category["name"],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor:
                const Color(0xFF8687E7),
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                ),
              ),
              child: const Text(
                "Add Category",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
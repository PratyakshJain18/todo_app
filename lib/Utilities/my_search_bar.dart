import 'package:flutter/material.dart';
class MySearchBar extends StatelessWidget {
  const MySearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SearchBar(
        hintText: "Search for your task...",
        leading: const Icon(
          Icons.search,
          color: Colors.white70,
          size: 32,
        ),
        backgroundColor: WidgetStateProperty.all(
          const Color(0xFF1E1E1E),
        ),
        side: WidgetStateProperty.all(
          const BorderSide(
            color: Colors.white38,
            width: 1,
          ),
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        hintStyle: WidgetStateProperty.all(
          const TextStyle(
            color: Colors.white54,
            fontSize: 16,
          ),
        ),
        textStyle: WidgetStateProperty.all(
          const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

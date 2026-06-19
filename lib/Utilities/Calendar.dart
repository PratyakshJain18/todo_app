import 'package:flutter/material.dart';

Future<DateTime?> showCustomDatePicker(BuildContext context) async {
  return await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2020),
    lastDate: DateTime(2030),

    cancelText: 'Cancel',
    confirmText: 'OK',

    builder: (context, child) {
      return Center(
        child: SizedBox(
          height: 500,
          child: Theme(
            data: ThemeData.dark().copyWith(
              colorScheme: const ColorScheme.dark(
                primary: Color(0xFF8B80F8),
                surface: Color(0xFF3A3A3A),
                onPrimary: Colors.white,
                onSurface: Colors.white,
              ), dialogTheme: DialogThemeData(backgroundColor: const Color(0xFF3A3A3A)),
            ),
            child: child!,
          ),
        ),
      );
    },
  );
}
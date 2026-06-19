import 'package:flutter/material.dart';

import '../Utilities/profile_tile.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Color.fromRGBO(18,18,18,1),
        title: Text("Settings", style: TextStyle(color: Colors.white),),
      ),
      backgroundColor: Color.fromRGBO(18,18,18,1),
      body:Padding(
        padding: const EdgeInsets.only(left:20.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left:20.0),
              child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Settings" , style: TextStyle(color: Colors.grey),)),
            ),
            ProfileTile(icon: Icons.colorize, title: "Change app Color"),
            ProfileTile(icon: Icons.text_fields, title: "Change app Typography"),
            ProfileTile(icon: Icons.language, title: "Change app language"),

            SizedBox(height: 20,),
            Padding(
              padding: EdgeInsets.only(left: 20),
              child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Import" , style: TextStyle(color: Colors.grey),)),
            ),
            ProfileTile(icon: Icons.import_export, title: "Import from Google Calendar")
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// import 'counter_logic.dart';
import 'gridstyle_logic.dart';
import 'theme_logic.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() {
    return _SettingScreenState();
  }
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {
    final pic =
        "https://static.vecteezy.com/system/resources/previews/025/869/585/non_2x/round-profile-image-of-man-avatar-for-social-networks-fashion-beauty-blue-and-black-bright-illustration-in-trendy-style-vector.jpg";
    bool dark = context.watch<ThemLogic>().dark;
    bool gridStyle = context.watch<GridStyleLogic>().gridStyle;
    return Scaffold(

      appBar: AppBar(
        title:Text("Setting"),

      ),
      body: ListView(
        children: [
          Padding(
            padding: EdgeInsets.all(16.0),
            child: CircleAvatar(
              radius:200,
              backgroundImage: NetworkImage(pic),
            ),
          ),
          Divider(),
           Card(
            child: ListTile(
              leading: Icon(Icons.lightbulb),
              title: Text("Switch to ${gridStyle ? "Grid" : "List"} Style"),
              trailing: Icon(dark ? Icons.dark_mode: Icons.light_mode),
              onTap: () {
                context.read<ThemLogic>().toggleDark();
              },
    
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.lightbulb),
              title: Text("Switch to ${gridStyle ? "Grid" : "List"} Style"),
              trailing: Icon(gridStyle ? Icons.grid_view : Icons.list),
              onTap: () {
                context.read<GridStyleLogic>().toggleStyle();
              },
    
            ),
          )
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart ';
import 'package:flutter_application_1/abouts_screen.dart';
import 'package:flutter_application_1/home_screen.dart';
import 'package:flutter_application_1/setting_screen.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'search_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() {
    return __MainScreenState();
  }
}

class __MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      tabs: [
        PersistentTabConfig(
          screen: HomeScreen(),
          item: ItemConfig(
            icon: Icon(Icons.home),
            title:"Home",
            activeForegroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
        PersistentTabConfig(
          screen: SearchScreen(),
          item: ItemConfig(
            icon: Icon(Icons.search),
            title:"Search",
            activeForegroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
        PersistentTabConfig(
          screen:  SettingScreen (),
          item: ItemConfig(
            icon: Icon(Icons.settings),
            title: "Settings",
            activeForegroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
        PersistentTabConfig(
          screen:  AboutScreen (),
          item: ItemConfig(
            icon: Icon(Icons.info),
            title: "About App",
            activeForegroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
        
      ],
      navBarBuilder: (NavBarConfig p1) {
        return Style1BottomNavBar(
          navBarConfig: p1,
          navBarDecoration: NavBarDecoration(
            color: Theme.of(context).colorScheme.onInverseSurface,
          ),
          );
      },
    );
  }
}

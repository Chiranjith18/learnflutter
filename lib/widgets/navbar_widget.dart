import 'package:flutter/material.dart';

class NavBarWidget extends StatefulWidget{
  const NavBarWidget({super.key});

  @override
  State<StatefulWidget> createState() =>_NavbarWidgetState();

}

class _NavbarWidgetState extends State<NavBarWidget>{
  int selected = 0;
  @override
  Widget build(BuildContext context){
    return NavigationBar(destinations: [
      NavigationDestination(icon: Icon(Icons.home), label: "home"),
      NavigationDestination(icon: Icon(Icons.person), label: "profile")
    ],
      onDestinationSelected:(int value){
        setState(() {
          selected = value;
        });

      },
      selectedIndex: selected,
    );
  }
}
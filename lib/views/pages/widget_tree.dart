import 'package:flutter/material.dart';
import 'package:learn/data/notifiers.dart';
import 'package:learn/views/pages/home_page.dart';
import 'package:learn/views/pages/profile_page.dart';
import '../../widgets/navbar_widget.dart';

List<Widget>pages = [HomePage(),ProfilePage()];
class WidgetTree extends StatelessWidget{
  const WidgetTree({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('Flutter'),centerTitle: true),
      body: ValueListenableBuilder(valueListenable: selectedPageNotifier, builder: (context, selectedpage, child) {
        return pages.elementAt(selectedpage);
      },),
      bottomNavigationBar: NavBarWidget(),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:learn/views/pages/widget_tree.dart';
import 'data/notifiers.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget{
  const MyApp({super.key});
  @override
  State<MyApp> createState() =>_MyAppState();
}

class _MyAppState extends State<MyApp>{
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: mode,
      builder: (context, value, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(colorScheme:ColorScheme.fromSeed(seedColor: Colors.teal, brightness: (value==true)?Brightness.dark:Brightness.light,),),
          home: WidgetTree(),

        );
      }
    );
  }

}



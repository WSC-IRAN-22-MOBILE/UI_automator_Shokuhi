import 'package:automator/routes/routes.dart';
import 'package:automator/screens/mainpage_screen.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    print("Application Startup");
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnePage(),
      routes: Routes,
    );
  }
}



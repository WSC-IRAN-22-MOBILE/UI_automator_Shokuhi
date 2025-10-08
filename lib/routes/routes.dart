import 'package:automator/screens/mainpage_screen.dart';
import 'package:automator/screens/second_screen.dart';
import 'package:flutter/material.dart';


final Map<String , WidgetBuilder> Routes = {

  OnePage.RouteName : (BuildContext context) => OnePage(),
  SecPage.RouteName : (BuildContext context) => SecPage(),

};
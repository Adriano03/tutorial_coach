import 'package:flutter/material.dart';

extension NavigationExtension on BuildContext {
  void pushNamed(String routeName) => Navigator.pushNamed(this, routeName);
  
}
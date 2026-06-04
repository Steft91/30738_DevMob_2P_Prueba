import 'package:flutter/material.dart';
import '../views/home_page.dart';
import '../views/detalle_page.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    "/": (context) => const HomePage(),
    "/detalle": (context) => const DetallePage(),
  };
}

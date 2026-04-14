
import 'package:flutter/material.dart';
import 'package:peliculas/routes/routes_barril.dart';


class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => HomeScreen(),
    'details':(context)=> DetailsScreen(),
    'look':(context)=> LookForScrren(),
  };
}
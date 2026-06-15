import 'package:flutter/material.dart';

import '../screens/dashboard_page.dart';
import '../screens/mascotas_perdidas_page.dart';

class AppRoutes {
  static const dashboard = "/";
  static const mascotas = "/mascotas";

  static Map<String, WidgetBuilder> routes = {
    dashboard: (context) => const DashboardPage(),
    mascotas: (context) => const MascotasPerdidasPage(),
  };
}
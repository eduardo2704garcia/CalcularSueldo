import 'package:flutter/material.dart';
import '../views/principal.view.dart';
import '../views/calcular_view.dart';
import '../views/historial_view.dart';
import '../views/reporte_view.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (_) => PrincipalView(),
    '/calcular': (_) => CalcularView(),
    '/historial': (_) => HistorialView(),
    '/reporte': (_) => ReporteView(),
  };
}

import 'package:flutter/material.dart';
import 'src/presentation/theme/temas_general.dart';
import 'src/presentation/routes/app_routes.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.light,
      routes: AppRoutes.routes,
      initialRoute: '/',
    );
  }
}

import 'package:flutter/material.dart';

class MenuLateral extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Theme.of(context).primaryColor),
            child: const Text(
              "Menú",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: Icon(Icons.calculate),
            title: Text("Calcular sueldo"),
            onTap: () => Navigator.pushNamed(context, "/"),
          ),
          ListTile(
            leading: Icon(Icons.history),
            title: Text("Historial"),
            onTap: () => Navigator.pushNamed(context, "/historial"),
          ),
          ListTile(
            leading: Icon(Icons.picture_as_pdf),
            title: Text("Reporte PDF"),
            onTap: () => Navigator.pushNamed(context, "/reporte"),
          ),
        ],
      ),
    );
  }
}

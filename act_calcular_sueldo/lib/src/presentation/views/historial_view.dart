import 'package:flutter/material.dart';
import '../../presentation/views/widgets/menu_lateral.dart';
import '../theme/tipografia.dart';

import '../viewmodels/historial_viewmodel.dart';

class HistorialView extends StatelessWidget {
  final vm = HistorialViewModel();

  @override
  Widget build(BuildContext context) {
    final data = vm.historial;

    return Scaffold(
      drawer: MenuLateral(),
      appBar: AppBar(
        title: Text("Historial"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: data.length,
        itemBuilder: (_, i) {
          final op = data[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            child: ListTile(
              leading: Icon(Icons.person),
              title: Text(op.nombre, style: AppText.label),
              subtitle: Text("Final: \$${op.salarioFinal.toStringAsFixed(2)}"),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../../src/presentation/theme/temas_botones.dart';
import '../../presentation/theme/tipografia.dart';
import '../../presentation/views/widgets/menu_lateral.dart';
import '../viewmodels/calculadora_viewmodel.dart';

class CalcularView extends StatefulWidget {
  @override
  State<CalcularView> createState() => _CalcularViewState();
}

class _CalcularViewState extends State<CalcularView> {
  final vm = CalculadoraViewModel();

  final nombreCtrl = TextEditingController();
  final salarioCtrl = TextEditingController();
  final porcentajeCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MenuLateral(),
      appBar: AppBar(
        title: Text('Calcular aumento'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Datos del operario", style: AppText.titulo),

            const SizedBox(height: 20),
            TextField(
              controller: nombreCtrl,
              decoration: InputDecoration(
                labelText: 'Nombre',
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 10),
            TextField(
              controller: salarioCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Salario base',
                prefixIcon: Icon(Icons.attach_money),
              ),
            ),

            const SizedBox(height: 10),
            TextField(
              controller: porcentajeCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Porcentaje aumento',
                prefixIcon: Icon(Icons.percent),
              ),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              style: AppButtons.primaryButton,
              onPressed: () {
                vm.calcular(
                  nombreCtrl.text,
                  double.tryParse(salarioCtrl.text) ?? 0,
                  double.tryParse(porcentajeCtrl.text) ?? 0,
                );
                setState(() {});
              },
              child: const Text("Calcular"),
            ),

            if (vm.resultado != null) ...[
              const SizedBox(height: 20),
              Text(
                "Salario final: \$${vm.resultado!.salarioFinal.toStringAsFixed(2)}",
                style: AppText.info,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

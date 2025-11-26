import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../../src/presentation/viewmodels/historial_viewmodel.dart';
import '../../../src/domain/entities/operario_entity.dart';

class ReporteView extends StatefulWidget {
  const ReporteView({Key? key}) : super(key: key);

  @override
  State<ReporteView> createState() => _ReporteViewState();
}

class _ReporteViewState extends State<ReporteView> {
  final HistorialViewModel viewModel = HistorialViewModel();

  OperarioEntity? selectedOperario;

  //PDF
  Future<void> generarPDF(OperarioEntity op) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text("Reporte de Operario", style: pw.TextStyle(fontSize: 24)),
              pw.SizedBox(height: 20),

              pw.Text(
                "Nombre: ${op.nombre}",
                style: pw.TextStyle(fontSize: 18),
              ),

              pw.SizedBox(height: 10),

              pw.Text("Salario Base: \$${op.salarioBase.toStringAsFixed(2)}"),
              pw.Text("Aumento: ${op.aumento.toStringAsFixed(1)}%"),
              pw.Text("Salario Final: \$${op.salarioFinal.toStringAsFixed(2)}"),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  //UI
  @override
  Widget build(BuildContext context) {
    final historial = viewModel.historial;

    return Scaffold(
      appBar: AppBar(title: const Text("Reporte de Operarios")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Selecciona un operario:",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            DropdownButton<OperarioEntity>(
              isExpanded: true,
              value: selectedOperario,
              hint: const Text("Elige un operario"),
              items: historial.map((op) {
                return DropdownMenuItem<OperarioEntity>(
                  value: op,
                  child: Text(op.nombre),
                );
              }).toList(),
              onChanged: (op) async {
                setState(() => selectedOperario = op);
                if (op != null) {
                  await generarPDF(op);
                }
              },
            ),

            const SizedBox(height: 20),

            const Text(
              "Historial completo:",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: historial.length,
                itemBuilder: (context, index) {
                  final op = historial[index];
                  return ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(op.nombre),
                    subtitle: Text(
                      "Salario Final: \$${op.salarioFinal.toStringAsFixed(2)}",
                    ),
                    onTap: () async {
                      setState(() => selectedOperario = op);
                      await generarPDF(op);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

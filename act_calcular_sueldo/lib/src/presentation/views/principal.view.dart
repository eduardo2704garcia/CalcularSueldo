import 'package:flutter/material.dart';
import '../../presentation/views/widgets/menu_lateral.dart';
import '../theme/tipografia.dart';

class PrincipalView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MenuLateral(),
      appBar: AppBar(title: const Text("Inicio")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //titulo
              Text("Bienvenido", style: AppText.titulo.copyWith(fontSize: 28)),
              const SizedBox(height: 10),

              //descripcion
              Text(
                "Esta aplicación permite calcular sueldos, almacenar registros "
                "y generar reportes PDF de cada operario.",
                style: AppText.info,
              ),

              const SizedBox(height: 30),

              //trj de funciones
              _buildFeatureCard(
                context: context,
                icon: Icons.calculate,
                title: "Calcular Sueldo",
                description:
                    "Ingresa el nombre y salario del operario para obtener el cálculo.",
                route: "/calcular",
              ),

              const SizedBox(height: 20),

              _buildFeatureCard(
                context: context,
                icon: Icons.history,
                title: "Historial",
                description:
                    "Consulta todos los operarios registrados recientemente.",
                route: "/historial",
              ),

              const SizedBox(height: 20),

              _buildFeatureCard(
                context: context,
                icon: Icons.picture_as_pdf,
                title: "Reporte PDF",
                description:
                    "Genera un documento PDF con la información de un operario.",
                route: "/reporte",
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  //tarjeta de opciones
  Widget _buildFeatureCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String description,
    required String route,
  }) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.25),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 40, color: Theme.of(context).primaryColor),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppText.titulo.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(description, style: AppText.info),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 18),
          ],
        ),
      ),
    );
  }
}

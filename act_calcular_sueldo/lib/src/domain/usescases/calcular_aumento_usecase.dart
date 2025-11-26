import '../entities/operario_entity.dart';

class CalcularAumentoUseCase {
  OperarioEntity ejecutar(String nombre, double salario, double porcentaje) {
    final aumento = salario * (porcentaje / 100);
    final finalSalario = salario + aumento;

    return OperarioEntity(
      nombre: nombre,
      salarioBase: salario,
      aumento: aumento,
      salarioFinal: finalSalario,
    );
  }
}

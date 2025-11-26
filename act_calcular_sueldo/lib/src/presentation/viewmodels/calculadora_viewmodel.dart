import '../../../src/domain/entities/operario_entity.dart';
import '../../../src/domain/usescases/calcular_aumento_usecase.dart';
import '../../../src/data/repositories_impl/historial_repository_impl.dart';

class CalculadoraViewModel {
  final _usecase = CalcularAumentoUseCase();
  final historialRepo =
      HistorialRepositoryImpl(); // ahora es la MISMA instancia

  OperarioEntity? resultado;

  void calcular(String nombre, double salario, double porcentaje) {
    resultado = _usecase.ejecutar(nombre, salario, porcentaje);
    historialRepo.agregar(resultado!); // se guarda correctamente
  }
}

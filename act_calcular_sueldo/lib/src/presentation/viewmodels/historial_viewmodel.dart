import '../../../src/data/repositories_impl/historial_repository_impl.dart';
import '../../domain/entities/operario_entity.dart';

class HistorialViewModel {
  final repo = HistorialRepositoryImpl();

  List<OperarioEntity> get historial => repo.obtenerTodo();
}

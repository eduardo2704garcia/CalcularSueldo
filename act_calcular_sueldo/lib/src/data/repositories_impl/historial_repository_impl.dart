import '../../domain/entities/operario_entity.dart';

class HistorialRepositoryImpl {
  static final HistorialRepositoryImpl _instancia =
      HistorialRepositoryImpl._interno();

  factory HistorialRepositoryImpl() => _instancia;

  HistorialRepositoryImpl._interno();

  final List<OperarioEntity> _historial = [];

  void agregar(OperarioEntity op) => _historial.add(op);

  List<OperarioEntity> obtenerTodo() => _historial;
}

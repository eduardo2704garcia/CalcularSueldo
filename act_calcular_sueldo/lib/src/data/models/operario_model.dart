import '../../domain/entities/operario_entity.dart';

class OperarioModel extends OperarioEntity {
  OperarioModel({
    required super.nombre,
    required super.salarioBase,
    required super.aumento,
    required super.salarioFinal,
  });

  Map<String, dynamic> toJson() => {
    "nombre": nombre,
    "salarioBase": salarioBase,
    "aumento": aumento,
    "salarioFinal": salarioFinal,
  };

  factory OperarioModel.fromJson(Map<String, dynamic> json) => OperarioModel(
    nombre: json["nombre"],
    salarioBase: json["salarioBase"],
    aumento: json["aumento"],
    salarioFinal: json["salarioFinal"],
  );
}

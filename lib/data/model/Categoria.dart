import 'api_model.dart';

class Categoria implements ApiModel {
  final int CAT_ID;
  final String CAT_UUID;
  final String CAT_NOMBRE;
  final String CAT_DESCRIPCION;
  final String CAT_ESTADO;

  Categoria({
    this.CAT_ID = 0,
    this.CAT_UUID = "",
    required this.CAT_NOMBRE,
    required this.CAT_DESCRIPCION,
    required this.CAT_ESTADO,
  });

  factory Categoria.fromJson(Map<String, dynamic> json) {
    return Categoria(
      CAT_ID: jsonInt(json["CAT_ID"]),
      CAT_UUID: jsonString(json["CAT_UUID"]),
      CAT_NOMBRE: jsonString(json["CAT_NOMBRE"]),
      CAT_DESCRIPCION: jsonString(json["CAT_DESCRIPCION"]),
      CAT_ESTADO: jsonString(json["CAT_ESTADO"]),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'CAT_NOMBRE': CAT_NOMBRE,
    'CAT_DESCRIPCION': CAT_DESCRIPCION,
    'CAT_ESTADO': CAT_ESTADO,
  };

  @override
  String get uuid => CAT_UUID;
}

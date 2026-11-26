import 'api_model.dart';

class Rol implements ApiModel {
  final int ROL_ID;
  final String ROL_UUID;
  final String ROL_NOMBRE;
  final String? ROL_DESCRIPCION;

  Rol({
    this.ROL_ID = 0,
    this.ROL_UUID = "",
    required this.ROL_NOMBRE,
    this.ROL_DESCRIPCION,
  });

  factory Rol.fromJson(Map<String, dynamic> json) {
    return Rol(
      ROL_ID: jsonInt(json["ROL_ID"]),
      ROL_UUID: jsonString(json["ROL_UUID"]),
      ROL_NOMBRE: jsonString(json["ROL_NOMBRE"]),
      ROL_DESCRIPCION: json["ROL_DESCRIPCION"] == null ? null : jsonString(json["ROL_DESCRIPCION"]),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'ROL_NOMBRE': ROL_NOMBRE,
    'ROL_DESCRIPCION': ROL_DESCRIPCION,
  };

  @override
  String get uuid => ROL_UUID;
}

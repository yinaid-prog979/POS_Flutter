import 'api_model.dart';

class Usuario implements ApiModel {
  final int USU_ID;
  final String USU_UUID;
  final String USU_NOMBRE;
  final String USU_USUARIO;
  final String USU_CONTRASENA;
  final String USU_ESTADO;
  final int USU_ROL_ID;

  Usuario({
    this.USU_ID = 0,
    this.USU_UUID = "",
    required this.USU_NOMBRE,
    required this.USU_USUARIO,
    required this.USU_CONTRASENA,
    required this.USU_ESTADO,
    required this.USU_ROL_ID,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      USU_ID: jsonInt(json["USU_ID"]),
      USU_UUID: jsonString(json["USU_UUID"]),
      USU_NOMBRE: jsonString(json["USU_NOMBRE"]),
      USU_USUARIO: jsonString(json["USU_USUARIO"]),
      USU_CONTRASENA: jsonString(json["USU_CONTRASENA"]),
      USU_ESTADO: jsonString(json["USU_ESTADO"]),
      USU_ROL_ID: jsonInt(json["USU_ROL_ID"]),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'USU_NOMBRE': USU_NOMBRE,
    'USU_USUARIO': USU_USUARIO,
    'USU_CONTRASENA': USU_CONTRASENA,
    'USU_ESTADO': USU_ESTADO,
    'USU_ROL_ID': USU_ROL_ID,
  };

  @override
  String get uuid => USU_UUID;
}

import 'api_model.dart';

class Mesa implements ApiModel {
  final int MES_ID;
  final String MES_UUID;
  final String MES_NOMBRE;
  final int MES_CAPACIDAD;
  final String MES_ESTADO;

  Mesa({
    this.MES_ID = 0,
    this.MES_UUID = "",
    required this.MES_NOMBRE,
    required this.MES_CAPACIDAD,
    required this.MES_ESTADO,
  });

  factory Mesa.fromJson(Map<String, dynamic> json) {
    return Mesa(
      MES_ID: jsonInt(json["MES_ID"]),
      MES_UUID: jsonString(json["MES_UUID"]),
      MES_NOMBRE: jsonString(json["MES_NOMBRE"]),
      MES_CAPACIDAD: jsonInt(json["MES_CAPACIDAD"]),
      MES_ESTADO: jsonString(json["MES_ESTADO"]),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'MES_NOMBRE': MES_NOMBRE,
    'MES_CAPACIDAD': MES_CAPACIDAD,
    'MES_ESTADO': MES_ESTADO,
  };

  @override
  String get uuid => MES_UUID;
}

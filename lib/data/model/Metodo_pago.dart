import 'api_model.dart';

class Metodo_pago implements ApiModel {
  final int MET_PAG_ID;
  final String MET_PAG_UUID;
  final String MET_PAG_NOMBRE;
  final String MET_PAG_ESTADO;
  final String MET_PAG_DESCRIPCION;

  Metodo_pago({
    this.MET_PAG_ID = 0,
    this.MET_PAG_UUID = "",
    required this.MET_PAG_NOMBRE,
    required this.MET_PAG_ESTADO,
    required this.MET_PAG_DESCRIPCION,
  });

  factory Metodo_pago.fromJson(Map<String, dynamic> json) {
    return Metodo_pago(
      MET_PAG_ID: jsonInt(json["MET_PAG_ID"]),
      MET_PAG_UUID: jsonString(json["MET_PAG_UUID"]),
      MET_PAG_NOMBRE: jsonString(json["MET_PAG_NOMBRE"]),
      MET_PAG_ESTADO: jsonString(json["MET_PAG_ESTADO"]),
      MET_PAG_DESCRIPCION: jsonString(json["MET_PAG_DESCRIPCION"]),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'MET_PAG_NOMBRE': MET_PAG_NOMBRE,
    'MET_PAG_ESTADO': MET_PAG_ESTADO,
    'MET_PAG_DESCRIPCION': MET_PAG_DESCRIPCION,
  };

  @override
  String get uuid => MET_PAG_UUID;
}

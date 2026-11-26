import 'api_model.dart';

class Estado_pedido implements ApiModel {
  final int EST_PED_ID;
  final String EST_PED_UUID;
  final String EST_PED_NOMBRE;
  final String EST_PED_DESCRIPCION;

  Estado_pedido({
    this.EST_PED_ID = 0,
    this.EST_PED_UUID = "",
    required this.EST_PED_NOMBRE,
    required this.EST_PED_DESCRIPCION,
  });

  factory Estado_pedido.fromJson(Map<String, dynamic> json) {
    return Estado_pedido(
      EST_PED_ID: jsonInt(json["EST_PED_ID"]),
      EST_PED_UUID: jsonString(json["EST_PED_UUID"]),
      EST_PED_NOMBRE: jsonString(json["EST_PED_NOMBRE"]),
      EST_PED_DESCRIPCION: jsonString(json["EST_PED_DESCRIPCION"]),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'EST_PED_NOMBRE': EST_PED_NOMBRE,
    'EST_PED_DESCRIPCION': EST_PED_DESCRIPCION,
  };

  @override
  String get uuid => EST_PED_UUID;
}

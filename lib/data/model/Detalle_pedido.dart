import 'api_model.dart';

class Detalle_pedido implements ApiModel {
  final int DET_PED_ID;
  final String DET_PED_UUID;
  final int DET_PED_CANTIDAD;
  final double DET_PED_PRECIO_UNITARIO;
  final double DET_PED_SUBTOTAL;
  final int DET_PED_PED_ID;
  final int DET_PED_PRO_ID;

  Detalle_pedido({
    this.DET_PED_ID = 0,
    this.DET_PED_UUID = "",
    required this.DET_PED_CANTIDAD,
    required this.DET_PED_PRECIO_UNITARIO,
    required this.DET_PED_SUBTOTAL,
    required this.DET_PED_PED_ID,
    required this.DET_PED_PRO_ID,
  });

  factory Detalle_pedido.fromJson(Map<String, dynamic> json) {
    return Detalle_pedido(
      DET_PED_ID: jsonInt(json["DET_PED_ID"]),
      DET_PED_UUID: jsonString(json["DET_PED_UUID"]),
      DET_PED_CANTIDAD: jsonInt(json["DET_PED_CANTIDAD"]),
      DET_PED_PRECIO_UNITARIO: jsonDouble(json["DET_PED_PRECIO_UNITARIO"]),
      DET_PED_SUBTOTAL: jsonDouble(json["DET_PED_SUBTOTAL"]),
      DET_PED_PED_ID: jsonInt(json["DET_PED_PED_ID"]),
      DET_PED_PRO_ID: jsonInt(json["DET_PED_PRO_ID"]),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'DET_PED_CANTIDAD': DET_PED_CANTIDAD,
    'DET_PED_PRECIO_UNITARIO': DET_PED_PRECIO_UNITARIO,
    'DET_PED_SUBTOTAL': DET_PED_SUBTOTAL,
    'DET_PED_PED_ID': DET_PED_PED_ID,
    'DET_PED_PRO_ID': DET_PED_PRO_ID,
  };

  @override
  String get uuid => DET_PED_UUID;
}

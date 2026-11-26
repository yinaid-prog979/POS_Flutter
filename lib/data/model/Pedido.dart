import 'api_model.dart';

class Pedido implements ApiModel {
  final int PED_ID;
  final String PED_UUID;
  final double PED_DESCUENTO;
  final double PED_IMPUESTO;
  final double PED_TOTAL;
  final String PED_FECHA_HORA;
  final String PED_NUMERO_ORDEN;
  final String PED_METODO_ENTREGA;
  final double PED_SUBTOTAL;
  final int PED_USU_ID;
  final int PED_MES_ID;
  final int PED_EST_PED_ID;

  Pedido({
    this.PED_ID = 0,
    this.PED_UUID = "",
    required this.PED_DESCUENTO,
    required this.PED_IMPUESTO,
    required this.PED_TOTAL,
    required this.PED_FECHA_HORA,
    required this.PED_NUMERO_ORDEN,
    required this.PED_METODO_ENTREGA,
    required this.PED_SUBTOTAL,
    required this.PED_USU_ID,
    required this.PED_MES_ID,
    required this.PED_EST_PED_ID,
  });

  factory Pedido.fromJson(Map<String, dynamic> json) {
    return Pedido(
      PED_ID: jsonInt(json["PED_ID"]),
      PED_UUID: jsonString(json["PED_UUID"]),
      PED_DESCUENTO: jsonDouble(json["PED_DESCUENTO"]),
      PED_IMPUESTO: jsonDouble(json["PED_IMPUESTO"]),
      PED_TOTAL: jsonDouble(json["PED_TOTAL"]),
      PED_FECHA_HORA: jsonString(json["PED_FECHA_HORA"]),
      PED_NUMERO_ORDEN: jsonString(json["PED_NUMERO_ORDEN"]),
      PED_METODO_ENTREGA: jsonString(json["PED_METODO_ENTREGA"]),
      PED_SUBTOTAL: jsonDouble(json["PED_SUBTOTAL"]),
      PED_USU_ID: jsonInt(json["PED_USU_ID"]),
      PED_MES_ID: jsonInt(json["PED_MES_ID"]),
      PED_EST_PED_ID: jsonInt(json["PED_EST_PED_ID"]),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'PED_DESCUENTO': PED_DESCUENTO,
    'PED_IMPUESTO': PED_IMPUESTO,
    'PED_TOTAL': PED_TOTAL,
    'PED_FECHA_HORA': PED_FECHA_HORA,
    'PED_NUMERO_ORDEN': PED_NUMERO_ORDEN,
    'PED_METODO_ENTREGA': PED_METODO_ENTREGA,
    'PED_SUBTOTAL': PED_SUBTOTAL,
    'PED_USU_ID': PED_USU_ID,
    'PED_MES_ID': PED_MES_ID,
    'PED_EST_PED_ID': PED_EST_PED_ID,
  };

  @override
  String get uuid => PED_UUID;
}

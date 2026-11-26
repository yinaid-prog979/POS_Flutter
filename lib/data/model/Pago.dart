import 'api_model.dart';

class Pago implements ApiModel {
  final int PAG_ID;
  final String PAG_UUID;
  final int PAG_ID_PAGO;
  final String PAG_REFERENCIA;
  final String PAG_ESTADO;
  final String PAG_FECHA_PAGO;
  final double PAG_VALOR_PAGADO;
  final int PAG_PED_ID;
  final int PAG_MET_PAG_ID;
  final int PAG_CAJ_ID;

  Pago({
    this.PAG_ID = 0,
    this.PAG_UUID = "",
    required this.PAG_ID_PAGO,
    required this.PAG_REFERENCIA,
    required this.PAG_ESTADO,
    required this.PAG_FECHA_PAGO,
    required this.PAG_VALOR_PAGADO,
    required this.PAG_PED_ID,
    required this.PAG_MET_PAG_ID,
    required this.PAG_CAJ_ID,
  });

  factory Pago.fromJson(Map<String, dynamic> json) {
    return Pago(
      PAG_ID: jsonInt(json["PAG_ID"]),
      PAG_UUID: jsonString(json["PAG_UUID"]),
      PAG_ID_PAGO: jsonInt(json["PAG_ID_PAGO"]),
      PAG_REFERENCIA: jsonString(json["PAG_REFERENCIA"]),
      PAG_ESTADO: jsonString(json["PAG_ESTADO"]),
      PAG_FECHA_PAGO: jsonString(json["PAG_FECHA_PAGO"]),
      PAG_VALOR_PAGADO: jsonDouble(json["PAG_VALOR_PAGADO"]),
      PAG_PED_ID: jsonInt(json["PAG_PED_ID"]),
      PAG_MET_PAG_ID: jsonInt(json["PAG_MET_PAG_ID"]),
      PAG_CAJ_ID: jsonInt(json["PAG_CAJ_ID"]),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'PAG_ID_PAGO': PAG_ID_PAGO,
    'PAG_REFERENCIA': PAG_REFERENCIA,
    'PAG_ESTADO': PAG_ESTADO,
    'PAG_FECHA_PAGO': PAG_FECHA_PAGO,
    'PAG_VALOR_PAGADO': PAG_VALOR_PAGADO,
    'PAG_PED_ID': PAG_PED_ID,
    'PAG_MET_PAG_ID': PAG_MET_PAG_ID,
    'PAG_CAJ_ID': PAG_CAJ_ID,
  };

  @override
  String get uuid => PAG_UUID;
}

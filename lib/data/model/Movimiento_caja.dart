import 'api_model.dart';

class Movimiento_caja implements ApiModel {
  final int MOV_CAJ_ID;
  final String MOV_CAJ_UUID;
  final String MOV_CAJ_TIPO_MOVIMIENTO;
  final double MOV_CAJ_MONTO;
  final String MOV_CAJ_DESCRIPCION;
  final String MOV_CAJ_FECHA_HORA;
  final int MOV_CAJ_CAJ_ID;

  Movimiento_caja({
    this.MOV_CAJ_ID = 0,
    this.MOV_CAJ_UUID = "",
    required this.MOV_CAJ_TIPO_MOVIMIENTO,
    required this.MOV_CAJ_MONTO,
    required this.MOV_CAJ_DESCRIPCION,
    required this.MOV_CAJ_FECHA_HORA,
    required this.MOV_CAJ_CAJ_ID,
  });

  factory Movimiento_caja.fromJson(Map<String, dynamic> json) {
    return Movimiento_caja(
      MOV_CAJ_ID: jsonInt(json["MOV_CAJ_ID"]),
      MOV_CAJ_UUID: jsonString(json["MOV_CAJ_UUID"]),
      MOV_CAJ_TIPO_MOVIMIENTO: jsonString(json["MOV_CAJ_TIPO_MOVIMIENTO"]),
      MOV_CAJ_MONTO: jsonDouble(json["MOV_CAJ_MONTO"]),
      MOV_CAJ_DESCRIPCION: jsonString(json["MOV_CAJ_DESCRIPCION"]),
      MOV_CAJ_FECHA_HORA: jsonString(json["MOV_CAJ_FECHA_HORA"]),
      MOV_CAJ_CAJ_ID: jsonInt(json["MOV_CAJ_CAJ_ID"]),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'MOV_CAJ_TIPO_MOVIMIENTO': MOV_CAJ_TIPO_MOVIMIENTO,
    'MOV_CAJ_MONTO': MOV_CAJ_MONTO,
    'MOV_CAJ_DESCRIPCION': MOV_CAJ_DESCRIPCION,
    'MOV_CAJ_FECHA_HORA': MOV_CAJ_FECHA_HORA,
    'MOV_CAJ_CAJ_ID': MOV_CAJ_CAJ_ID,
  };

  @override
  String get uuid => MOV_CAJ_UUID;
}

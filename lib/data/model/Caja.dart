import 'api_model.dart';

class Caja implements ApiModel {
  final int CAJ_ID;
  final String CAJ_UUID;
  final int CAJ_ID_CAJA;
  final String CAJ_FECHA_APERTURA;
  final String CAJ_ESTADO;
  final double CAJ_SALDO_INICIAL;
  final double? CAJ_SALDO_FINAL;
  final String? CAJ_FECHA_CIERRE;

  Caja({
    this.CAJ_ID = 0,
    this.CAJ_UUID = "",
    required this.CAJ_ID_CAJA,
    required this.CAJ_FECHA_APERTURA,
    required this.CAJ_ESTADO,
    required this.CAJ_SALDO_INICIAL,
    this.CAJ_SALDO_FINAL,
    this.CAJ_FECHA_CIERRE,
  });

  factory Caja.fromJson(Map<String, dynamic> json) {
    return Caja(
      CAJ_ID: jsonInt(json["CAJ_ID"]),
      CAJ_UUID: jsonString(json["CAJ_UUID"]),
      CAJ_ID_CAJA: jsonInt(json["CAJ_ID_CAJA"]),
      CAJ_FECHA_APERTURA: jsonString(json["CAJ_FECHA_APERTURA"]),
      CAJ_ESTADO: jsonString(json["CAJ_ESTADO"]),
      CAJ_SALDO_INICIAL: jsonDouble(json["CAJ_SALDO_INICIAL"]),
      CAJ_SALDO_FINAL: json["CAJ_SALDO_FINAL"] == null ? null : jsonDouble(json["CAJ_SALDO_FINAL"]),
      CAJ_FECHA_CIERRE: json["CAJ_FECHA_CIERRE"] == null ? null : jsonString(json["CAJ_FECHA_CIERRE"]),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'CAJ_ID_CAJA': CAJ_ID_CAJA,
    'CAJ_FECHA_APERTURA': CAJ_FECHA_APERTURA,
    'CAJ_ESTADO': CAJ_ESTADO,
    'CAJ_SALDO_INICIAL': CAJ_SALDO_INICIAL,
    'CAJ_SALDO_FINAL': CAJ_SALDO_FINAL,
    'CAJ_FECHA_CIERRE': CAJ_FECHA_CIERRE,
  };

  @override
  String get uuid => CAJ_UUID;
}
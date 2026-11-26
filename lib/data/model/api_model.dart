/// Contrato que deben cumplir todos los modelos para trabajar con CrudService.
abstract class ApiModel {
  String get uuid;
  Map<String, dynamic> toJson();
}

/// Convierte valores recibidos desde JSON de forma segura.
int jsonInt(dynamic value) => value is int ? value : int.parse(value.toString());
double jsonDouble(dynamic value) => value is num ? value.toDouble() : double.parse(value.toString());
String jsonString(dynamic value) => value?.toString() ?? '';
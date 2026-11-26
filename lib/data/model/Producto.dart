import 'api_model.dart';

class Producto implements ApiModel {
  final int PRO_ID;
  final String PRO_UUID;
  final String PRO_NOMBRE;
  final String PRO_DESCRIPCION;
  final double PRO_PRECIO;
  final int PRO_DISPONIBLE;
  final String PRO_ESTADO;
  final int PRO_CAT_ID;

  Producto({
    this.PRO_ID = 0,
    this.PRO_UUID = "",
    required this.PRO_NOMBRE,
    required this.PRO_DESCRIPCION,
    required this.PRO_PRECIO,
    required this.PRO_DISPONIBLE,
    required this.PRO_ESTADO,
    required this.PRO_CAT_ID,
  });

  factory Producto.fromJson(Map<String, dynamic> json) {
    return Producto(
      PRO_ID: jsonInt(json["PRO_ID"]),
      PRO_UUID: jsonString(json["PRO_UUID"]),
      PRO_NOMBRE: jsonString(json["PRO_NOMBRE"]),
      PRO_DESCRIPCION: jsonString(json["PRO_DESCRIPCION"]),
      PRO_PRECIO: jsonDouble(json["PRO_PRECIO"]),
      PRO_DISPONIBLE: jsonInt(json["PRO_DISPONIBLE"]),
      PRO_ESTADO: jsonString(json["PRO_ESTADO"]),
      PRO_CAT_ID: jsonInt(json["PRO_CAT_ID"]),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'PRO_NOMBRE': PRO_NOMBRE,
    'PRO_DESCRIPCION': PRO_DESCRIPCION,
    'PRO_PRECIO': PRO_PRECIO,
    'PRO_DISPONIBLE': PRO_DISPONIBLE,
    'PRO_ESTADO': PRO_ESTADO,
    'PRO_CAT_ID': PRO_CAT_ID,
  };

  @override
  String get uuid => PRO_UUID;
}

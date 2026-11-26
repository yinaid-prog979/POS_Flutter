import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/ruta.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  ApiException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

/// Capa HTTP: manda y recibe JSON (el backend Flask usa request.get_json()).
class ApiService {
  static const _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  static const _timeout = Duration(seconds: 15);

  // IMPORTANTE: las colecciones llevan "/" final (ej. productos/) porque Flask
  // redirige (308) sin la barra y el redirect no se sigue en POST/PUT.
  static Uri _uri(String path) => Uri.parse('${Ruta.baseUrl}$path');

  static Future<dynamic> get(String path) =>
      _send(() => http.get(_uri(path), headers: _headers));

  static Future<dynamic> post(String path, Map<String, dynamic> body) =>
      _send(() => http.post(_uri(path), headers: _headers, body: jsonEncode(body)));

  static Future<dynamic> put(String path, Map<String, dynamic> body) =>
      _send(() => http.put(_uri(path), headers: _headers, body: jsonEncode(body)));

  static Future<dynamic> delete(String path) =>
      _send(() => http.delete(_uri(path), headers: _headers));

  static Future<dynamic> _send(Future<http.Response> Function() request) async {
    final http.Response r;
    try {
      r = await request().timeout(_timeout);
    } on TimeoutException {
      throw ApiException('El servidor no respondió. Revisa la conexión.');
    } catch (e) {
      throw ApiException('No se pudo conectar con el servidor (${e}).');
    }

    dynamic body;
    if (r.body.isNotEmpty) {
      try {
        body = jsonDecode(utf8.decode(r.bodyBytes));
      } catch (_) {
        body = null;
      }
    }

    if (r.statusCode >= 400) {
      throw ApiException(mensaje(body) ?? 'Error del servidor (${r.statusCode})', r.statusCode);
    }
    return body;
  }

  /// El backend responde "Mensaje" o "mensaje" según el endpoint.
  static String? mensaje(dynamic body) {
    if (body is Map) {
      for (final k in ['Mensaje', 'mensaje', 'message']) {
        if (body[k] is String) return body[k] as String;
      }
    }
    return null;
  }

  /// La lista llega en formatos distintos según el endpoint:
  ///  - usuarios:        [ ... ]
  ///  - cajas y roles:   { "mensaje": [ ... ] }
  ///  - el resto:        { "Mensaje": "...", "data": [ ... ] }
  static List<Map<String, dynamic>> extraerLista(dynamic body) {
    dynamic lista = body;
    if (body is Map) {
      lista = body['data'] ?? body['Data'] ?? body['mensaje'] ?? body['Mensaje'];
    }
    if (lista is! List) return [];
    return lista.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }
}

import 'package:cesar_fluter/data/model/api_model.dart';
import 'api_service.dart';

/// CRUD genérico contra el backend Flask.
/// Cada entidad solo declara su endpoint y su fromJson.
class CrudService<T extends ApiModel> {
  final String endpoint; // ej. 'productos'
  final T Function(Map<String, dynamic>) fromJson;

  const CrudService(this.endpoint, this.fromJson);

  /// GET /endpoint/
  Future<List<T>> listar() async {
    final body = await ApiService.get('$endpoint/');
    return ApiService.extraerLista(body).map(fromJson).toList();
  }

  /// POST /endpoint/  → devuelve el mensaje del servidor
  Future<String> crear(T item) async {
    final body = await ApiService.post('$endpoint/', item.toJson());
    return ApiService.mensaje(body) ?? 'Creado correctamente';
  }

  /// PUT /endpoint/<uuid>  (el backend exige TODOS los campos)
  Future<String> actualizar(T item) async {
    final body = await ApiService.put('$endpoint/${item.uuid}', item.toJson());
    return ApiService.mensaje(body) ?? 'Actualizado correctamente';
  }

  /// DELETE /endpoint/<uuid>
  Future<String> eliminar(String uuid) async {
    final body = await ApiService.delete('$endpoint/$uuid');
    return ApiService.mensaje(body) ?? 'Eliminado correctamente';
  }
}
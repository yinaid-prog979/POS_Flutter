import 'package:cesar_fluter/data/model/Categoria.dart';
import 'crud_service.dart';

/// Endpoint: /categorias/
class CategoriaService extends CrudService<Categoria> {
  CategoriaService() : super('categorias', Categoria.fromJson);
}

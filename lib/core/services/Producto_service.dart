import 'package:cesar_fluter/data/model/Producto.dart';
import 'crud_service.dart';

/// Endpoint: /productos/
class ProductoService extends CrudService<Producto> {
  ProductoService() : super('productos', Producto.fromJson);
}

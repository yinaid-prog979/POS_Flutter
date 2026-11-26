import 'package:cesar_fluter/data/model/Estado_pedido.dart';
import 'crud_service.dart';

/// Endpoint: /estados-pedido/
class EstadoPedidoService extends CrudService<Estado_pedido> {
  EstadoPedidoService() : super('estados-pedido', Estado_pedido.fromJson);
}

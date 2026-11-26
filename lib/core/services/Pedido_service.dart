import 'package:cesar_fluter/data/model/Pedido.dart';

import 'crud_service.dart';

/// Endpoint: /pedidos/
class PedidoService extends CrudService<Pedido> {
  PedidoService() : super('pedidos', Pedido.fromJson);
}

import 'package:cesar_fluter/data/model/Detalle_pedido.dart';
import 'crud_service.dart';

/// Endpoint: /detalles-pedido/
class DetallePedidoService extends CrudService<Detalle_pedido> {
  DetallePedidoService() : super('detalles-pedido', Detalle_pedido.fromJson);
}

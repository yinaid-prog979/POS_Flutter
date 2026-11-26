import 'package:cesar_fluter/data/model/Movimiento_caja.dart';
import 'crud_service.dart';

/// Endpoint: /movimientos-caja/
class MovimientoCajaService extends CrudService<Movimiento_caja> {
  MovimientoCajaService() : super('movimientos-caja', Movimiento_caja.fromJson);
}

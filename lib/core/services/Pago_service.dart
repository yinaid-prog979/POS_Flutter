import 'package:cesar_fluter/data/model/Pago.dart';

import 'crud_service.dart';

/// Endpoint: /pagos/
class PagoService extends CrudService<Pago> {
  PagoService() : super('pagos', Pago.fromJson);
}

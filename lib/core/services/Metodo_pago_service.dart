import 'package:cesar_fluter/data/model/Metodo_pago.dart';

import 'crud_service.dart';

/// Endpoint: /metodos-pago/
class MetodoPagoService extends CrudService<Metodo_pago> {
  MetodoPagoService() : super('metodos-pago', Metodo_pago.fromJson);
}

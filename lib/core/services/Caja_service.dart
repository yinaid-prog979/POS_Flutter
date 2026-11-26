import 'package:cesar_fluter/data/model/Caja.dart';


import 'crud_service.dart';

/// Endpoint: /cajas/
class CajaService extends CrudService<Caja> {
  CajaService() : super('cajas', Caja.fromJson);
}

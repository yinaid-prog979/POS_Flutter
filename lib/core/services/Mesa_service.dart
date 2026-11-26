import 'package:cesar_fluter/data/model/Mesa.dart';


import 'crud_service.dart';

/// Endpoint: /mesas/
class MesaService extends CrudService<Mesa> {
  MesaService() : super('mesas', Mesa.fromJson);
}

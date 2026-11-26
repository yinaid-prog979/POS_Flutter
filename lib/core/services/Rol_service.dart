import 'package:cesar_fluter/data/model/Rol.dart';
import 'crud_service.dart';

/// Endpoint: /roles/
class RolService extends CrudService<Rol> {
  RolService() : super('roles', Rol.fromJson);
}

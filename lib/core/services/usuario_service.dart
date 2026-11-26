import 'package:cesar_fluter/data/model/Usuario.dart';
import 'crud_service.dart';

/// Endpoint: /usuarios/
class UsuarioService extends CrudService<Usuario> {
  UsuarioService() : super('usuarios', Usuario.fromJson);
} 
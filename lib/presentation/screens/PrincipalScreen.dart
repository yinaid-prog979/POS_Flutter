import 'package:flutter/material.dart';
import '../../core/services/usuario_service.dart';
import '../../data/model/Usuario.dart';
import 'editar_screen.dart';

class PrincipalScreen extends StatefulWidget {
  const PrincipalScreen({super.key});

  @override
  State<PrincipalScreen> createState() => _PrincipalScreenState();
}

class _PrincipalScreenState extends State<PrincipalScreen> {
  final UsuarioService servicio = UsuarioService();
  late Future<List<Usuario>> usuarios;

  @override
  void initState() {
    super.initState();
    usuarios = servicio.listar();
  }

  void recargar() {
    setState(() => usuarios = servicio.listar());
  }

  Future<void> eliminar(Usuario usuario) async {
    if (usuario.uuid.isEmpty) {
      _mensaje('El usuario no tiene UUID; no se puede eliminar.');
      return;
    }
    try {
      await servicio.eliminar(usuario.uuid);
      recargar();
    } catch (e) {
      _mensaje('No se pudo eliminar: $e');
    }
  }

  void _mensaje(String mensaje) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Usuarios')),
      body: FutureBuilder<List<Usuario>>(
        future: usuarios,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('No se pudieron cargar los usuarios.\n${snapshot.error}'),
                    const SizedBox(height: 12),
                    ElevatedButton(onPressed: recargar, child: const Text('Reintentar')),
                  ],
                ),
              ),
            );
          }

          final data = snapshot.data ?? [];
          if (data.isEmpty) return const Center(child: Text('No hay usuarios registrados.'));

          return RefreshIndicator(
            onRefresh: () async => recargar(),
            child: ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final usuario = data[index];
                return ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(usuario.USU_NOMBRE),
                  subtitle: Text('${usuario.USU_USUARIO} • ${usuario.USU_ESTADO}'),
                  onTap: () async {
                    final cambio = await Navigator.push<bool>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditarScreen(user: usuario),
                      ),
                    );
                    if (cambio == true) recargar();
                  },
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => eliminar(usuario),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final creado = await Navigator.pushNamed(context, '/registro');
          if (creado == true) recargar();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

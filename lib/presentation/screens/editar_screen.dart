import 'package:flutter/material.dart';
import '../../core/services/usuario_service.dart';
import '../../data/model/Usuario.dart';

class EditarScreen extends StatefulWidget {
  final Usuario user;
  const EditarScreen({super.key, required this.user});

  @override
  State<EditarScreen> createState() => _EditarScreenState();
}

class _EditarScreenState extends State<EditarScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController cNombre;
  late final TextEditingController cUsuario;
  late final TextEditingController cPassword;
  final servicio = UsuarioService();

  late String estado;
  late int rolId;
  bool loading = false;

  @override
  void initState() {
    super.initState();
    cNombre = TextEditingController(text: widget.user.USU_NOMBRE);
    cUsuario = TextEditingController(text: widget.user.USU_USUARIO);
    cPassword = TextEditingController();
    estado = widget.user.USU_ESTADO;
    rolId = widget.user.USU_ROL_ID;
  }

  Future<void> editar() async {
    if (!_formKey.currentState!.validate()) return;
    if (widget.user.uuid.isEmpty) {
      _mensaje('El usuario no tiene UUID. Verifica que el backend envíe USU_UUID.');
      return;
    }
    setState(() => loading = true);
    try {
      final usuario = Usuario(
        USU_ID: widget.user.USU_ID,
        USU_UUID: widget.user.USU_UUID,
        USU_NOMBRE: cNombre.text.trim(),
        USU_USUARIO: cUsuario.text.trim(),
        // Si se deja vacío, se conserva la contraseña existente.
        USU_CONTRASENA: cPassword.text.isEmpty
            ? widget.user.USU_CONTRASENA
            : cPassword.text,
        USU_ESTADO: estado,
        USU_ROL_ID: rolId,
      );
      await servicio.actualizar(usuario);
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      _mensaje('Error al actualizar: $e');
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  void _mensaje(String texto) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<void> eliminar() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar usuario'),
        content: const Text('¿Seguro que deseas eliminar este usuario?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Eliminar')),
        ],
      ),
    );
    if (confirmar != true) return;
    setState(() => loading = true);
    try {
      await servicio.eliminar(widget.user.uuid);
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      _mensaje('No se pudo eliminar: $e');
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    cNombre.dispose();
    cUsuario.dispose();
    cPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar usuario'),
        actions: [
          IconButton(
            onPressed: loading ? null : eliminar,
            icon: const Icon(Icons.delete),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: cNombre,
              decoration: const InputDecoration(labelText: 'Nombre'),
              validator: (v) => v == null || v.trim().isEmpty ? 'Ingrese el nombre' : null,
            ),
            TextFormField(
              controller: cUsuario,
              decoration: const InputDecoration(labelText: 'Nombre de usuario'),
              validator: (v) => v == null || v.trim().isEmpty ? 'Ingrese el usuario' : null,
            ),
            TextFormField(
              controller: cPassword,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Nueva contraseña (opcional)'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              value: rolId,
              decoration: const InputDecoration(labelText: 'ID del rol'),
              items: const [
                DropdownMenuItem(value: 1, child: Text('Administrador (ID 1)')),
                DropdownMenuItem(value: 2, child: Text('Funcionario (ID 2)')),
              ],
              onChanged: (v) => setState(() => rolId = v ?? rolId),
            ),
            DropdownButtonFormField<String>(
              value: estado,
              decoration: const InputDecoration(labelText: 'Estado'),
              items: const [
                DropdownMenuItem(value: 'ACTIVO', child: Text('Activo')),
                DropdownMenuItem(value: 'INACTIVO', child: Text('Inactivo')),
              ],
              onChanged: (v) => setState(() => estado = v ?? estado),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: loading ? null : editar,
              child: loading
                  ? const CircularProgressIndicator()
                  : const Text('Guardar cambios'),
            ),
          ],
        ),
      ),
    );
  }
}

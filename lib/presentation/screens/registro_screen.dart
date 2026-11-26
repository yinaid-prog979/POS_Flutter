import 'package:flutter/material.dart';
import '../../core/services/usuario_service.dart';
import '../../data/model/Usuario.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _formKey = GlobalKey<FormState>();
  final cNombre = TextEditingController();
  final cUsuario = TextEditingController();
  final cPassword = TextEditingController();
  final servicio = UsuarioService();

  String estado = 'ACTIVO';
  int rolId = 1;
  bool loading = false;

  Future<void> registrar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => loading = true);
    try {
      final usuario = Usuario(
        USU_NOMBRE: cNombre.text.trim(),
        USU_USUARIO: cUsuario.text.trim(),
        USU_CONTRASENA: cPassword.text,
        USU_ESTADO: estado,
        USU_ROL_ID: rolId,
      );
      await servicio.crear(usuario);
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al registrar: $e')),
        );
      }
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
      appBar: AppBar(title: const Text('Registrar usuario')),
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
              decoration: const InputDecoration(labelText: 'Contraseña'),
              validator: (v) => v == null || v.isEmpty ? 'Ingrese la contraseña' : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              value: rolId,
              decoration: const InputDecoration(labelText: 'ID del rol'),
              items: const [
                DropdownMenuItem(value: 1, child: Text('Administrador (ID 1)')),
                DropdownMenuItem(value: 2, child: Text('Funcionario (ID 2)')),
              ],
              onChanged: (v) => setState(() => rolId = v ?? 1),
            ),
            DropdownButtonFormField<String>(
              value: estado,
              decoration: const InputDecoration(labelText: 'Estado'),
              items: const [
                DropdownMenuItem(value: 'ACTIVO', child: Text('Activo')),
                DropdownMenuItem(value: 'INACTIVO', child: Text('Inactivo')),
              ],
              onChanged: (v) => setState(() => estado = v ?? 'ACTIVO'),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: loading ? null : registrar,
              child: loading
                  ? const CircularProgressIndicator()
                  : const Text('Registrar'),
            ),
          ],
        ),
      ),
    );
  }
}

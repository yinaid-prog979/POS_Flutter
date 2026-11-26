import 'package:flutter/material.dart';
import '../../data/model/api_model.dart';
import '../../data/model/Caja.dart';
import '../../data/model/Categoria.dart';
import '../../data/model/Detalle_pedido.dart';
import '../../data/model/Estado_pedido.dart';
import '../../data/model/Mesa.dart';
import '../../data/model/Metodo_pago.dart';
import '../../data/model/Movimiento_caja.dart';
import '../../data/model/Pago.dart';
import '../../data/model/Pedido.dart';
import '../../data/model/Producto.dart';
import '../../data/model/Rol.dart';
import '../../data/model/Usuario.dart';

/// Pantalla local para comprobar que cada modelo puede:
/// 1. Construirse desde un Map (fromJson).
/// 2. Convertirse nuevamente a Map (toJson).
/// 3. Exponer su UUID mediante ApiModel.
class VerificarModelosScreen extends StatefulWidget {
  const VerificarModelosScreen({super.key});

  @override
  State<VerificarModelosScreen> createState() => _VerificarModelosScreenState();
}

class _VerificarModelosScreenState extends State<VerificarModelosScreen> {
  late List<_ResultadoModelo> resultados;

  final List<_PruebaModelo> pruebas = [
      _PruebaModelo(nombre: 'Caja', crear: Caja.fromJson, datos: {"CAJ_ID": 1, "CAJ_UUID": "uuid-caja", "CAJ_ID_CAJA": 1, "CAJ_FECHA_APERTURA": "2026-10-30 08:00:00", "CAJ_ESTADO": "ABIERTA", "CAJ_SALDO_INICIAL": 100000.0, "CAJ_SALDO_FINAL": null, "CAJ_FECHA_CIERRE": null}),
      _PruebaModelo(nombre: 'Categoría', crear: Categoria.fromJson, datos: {"CAT_ID": 1, "CAT_UUID": "uuid-categoria", "CAT_NOMBRE": "Bebidas", "CAT_DESCRIPCION": "Bebidas frías y calientes", "CAT_ESTADO": "ACTIVO"}),
      _PruebaModelo(nombre: 'Detalle de pedido', crear: Detalle_pedido.fromJson, datos: {"DET_PED_ID": 1, "DET_PED_UUID": "uuid-detalle", "DET_PED_CANTIDAD": 2, "DET_PED_PRECIO_UNITARIO": 5000.0, "DET_PED_SUBTOTAL": 10000.0, "DET_PED_PED_ID": 1, "DET_PED_PRO_ID": 1}),
      _PruebaModelo(nombre: 'Estado de pedido', crear: Estado_pedido.fromJson, datos: {"EST_PED_ID": 1, "EST_PED_UUID": "uuid-estado", "EST_PED_NOMBRE": "Pendiente", "EST_PED_DESCRIPCION": "Pedido en espera"}),
      _PruebaModelo(nombre: 'Mesa', crear: Mesa.fromJson, datos: {"MES_ID": 1, "MES_UUID": "uuid-mesa", "MES_NOMBRE": "Mesa 1", "MES_CAPACIDAD": 4, "MES_ESTADO": "DISPONIBLE"}),
      _PruebaModelo(nombre: 'Método de pago', crear: Metodo_pago.fromJson, datos: {"MET_PAG_ID": 1, "MET_PAG_UUID": "uuid-metodo", "MET_PAG_NOMBRE": "Efectivo", "MET_PAG_ESTADO": "ACTIVO", "MET_PAG_DESCRIPCION": "Pago en efectivo"}),
      _PruebaModelo(nombre: 'Movimiento de caja', crear: Movimiento_caja.fromJson, datos: {"MOV_CAJ_ID": 1, "MOV_CAJ_UUID": "uuid-movimiento", "MOV_CAJ_TIPO_MOVIMIENTO": "INGRESO", "MOV_CAJ_MONTO": 50000.0, "MOV_CAJ_DESCRIPCION": "Venta", "MOV_CAJ_FECHA_HORA": "2026-10-30 10:00:00", "MOV_CAJ_CAJ_ID": 1}),
      _PruebaModelo(nombre: 'Pago', crear: Pago.fromJson, datos: {"PAG_ID": 1, "PAG_UUID": "uuid-pago", "PAG_ID_PAGO": 1, "PAG_REFERENCIA": "REF-001", "PAG_ESTADO": "PAGADO", "PAG_FECHA_PAGO": "2026-10-30", "PAG_VALOR_PAGADO": 10000.0, "PAG_PED_ID": 1, "PAG_MET_PAG_ID": 1, "PAG_CAJ_ID": 1}),
      _PruebaModelo(nombre: 'Pedido', crear: Pedido.fromJson, datos: {"PED_ID": 1, "PED_UUID": "uuid-pedido", "PED_DESCUENTO": 0.0, "PED_IMPUESTO": 0.0, "PED_TOTAL": 10000.0, "PED_FECHA_HORA": "2026-10-30 10:00:00", "PED_NUMERO_ORDEN": "ORD-001", "PED_METODO_ENTREGA": "MESA", "PED_SUBTOTAL": 10000.0, "PED_USU_ID": 1, "PED_MES_ID": 1, "PED_EST_PED_ID": 1}),
      _PruebaModelo(nombre: 'Producto', crear: Producto.fromJson, datos: {"PRO_ID": 1, "PRO_UUID": "uuid-producto", "PRO_NOMBRE": "Café", "PRO_DESCRIPCION": "Café negro", "PRO_PRECIO": 5000.0, "PRO_DISPONIBLE": 1, "PRO_ESTADO": "ACTIVO", "PRO_CAT_ID": 1}),
      _PruebaModelo(nombre: 'Rol', crear: Rol.fromJson, datos: {"ROL_ID": 1, "ROL_UUID": "uuid-rol", "ROL_NOMBRE": "Administrador", "ROL_DESCRIPCION": "Acceso total"}),
      _PruebaModelo(nombre: 'Usuario', crear: Usuario.fromJson, datos: {"USU_ID": 1, "USU_UUID": "uuid-usuario", "USU_NOMBRE": "Usuario de prueba", "USU_USUARIO": "admin", "USU_CONTRASENA": "demo", "USU_ESTADO": "ACTIVO", "USU_ROL_ID": 1}),
  ];

  @override
  void initState() {
    super.initState();
    _ejecutarPruebas();
  }

  void _ejecutarPruebas() {
    resultados = pruebas.map((prueba) {
      try {
        final ApiModel modelo = prueba.crear(prueba.datos);
        final Map<String, dynamic> json = modelo.toJson();

        // Se vuelve a construir el modelo usando el JSON generado.
        prueba.crear(json);

        final bool uuidValido = modelo.uuid.isNotEmpty;
        final bool jsonValido = json.isNotEmpty;

        if (!uuidValido || !jsonValido) {
          return _ResultadoModelo(
            nombre: prueba.nombre,
            correcto: false,
            detalle: !uuidValido ? 'El UUID está vacío' : 'toJson() está vacío',
          );
        }

        return _ResultadoModelo(
          nombre: prueba.nombre,
          correcto: true,
          detalle: 'fromJson, toJson y UUID funcionan',
        );
      } catch (error) {
        return _ResultadoModelo(
          nombre: prueba.nombre,
          correcto: false,
          detalle: error.toString(),
        );
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final int correctos = resultados.where((r) => r.correcto).length;
    final int errores = resultados.length - correctos;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verificación de modelos'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(_ejecutarPruebas);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Resultado de las pruebas',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '$correctos de ${resultados.length} modelos correctos',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: resultados.isEmpty ? 0 : correctos / resultados.length,
                      minHeight: 9,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _contador(Icons.check_circle, '$correctos correctos', Colors.green),
                        const SizedBox(width: 18),
                        _contador(Icons.error, '$errores errores', Colors.red),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Detalle por modelo',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...resultados.map((resultado) => Card(
              child: ListTile(
                leading: Icon(
                  resultado.correcto ? Icons.check_circle : Icons.cancel,
                  color: resultado.correcto ? Colors.green : Colors.red,
                ),
                title: Text(
                  resultado.nombre,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(resultado.detalle),
                trailing: Icon(
                  resultado.correcto ? Icons.verified : Icons.warning_amber,
                  color: resultado.correcto ? Colors.green : Colors.red,
                ),
              ),
            )),
            const SizedBox(height: 12),
            const Text(
              'Nota: estas pruebas son locales. No comprueban la conexión con Flask ni la estructura real de MySQL.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: () => setState(_ejecutarPruebas),
              icon: const Icon(Icons.refresh),
              label: const Text('Volver a ejecutar'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contador(IconData icono, String texto, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icono, color: color, size: 18),
        const SizedBox(width: 5),
        Text(texto, style: TextStyle(color: color, fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _PruebaModelo {
  final String nombre;
  final ApiModel Function(Map<String, dynamic>) crear;
  final Map<String, dynamic> datos;

  const _PruebaModelo({
    required this.nombre,
    required this.crear,
    required this.datos,
  });
}

class _ResultadoModelo {
  final String nombre;
  final bool correcto;
  final String detalle;

  const _ResultadoModelo({
    required this.nombre,
    required this.correcto,
    required this.detalle,
  });
}

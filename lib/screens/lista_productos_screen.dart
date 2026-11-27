import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/producto.dart';
import '../widgets/producto_card.dart';
import 'formulario_producto_screen.dart';

class ListaProductosScreen extends StatefulWidget {
  const ListaProductosScreen({super.key});

  @override
  State<ListaProductosScreen> createState() => _ListaProductosScreenState();
}

class _ListaProductosScreenState extends State<ListaProductosScreen> {
  final _database = DatabaseHelper.instancia;

  List<Producto> _productos = [];
  bool _cargando = true;
  bool _eliminando = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _cargarProductos();
  }

  Future<void> _cargarProductos() async {
    setState(() {
      _cargando = true;
      _error = null;
    });

    try {
      final productos = await _database.obtenerProductos();

      if (!mounted) return;

      setState(() {
        _productos = productos;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = 'No se pudieron consultar los productos.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _cargando = false;
        });
      }
    }
  }

  void _mostrarMensaje(String mensaje, {bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: error ? Colors.red : Colors.green.shade700,
      ),
    );
  }

  Future<void> _abrirFormulario({Producto? producto}) async {
    final resultado = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => FormularioProductoScreen(producto: producto),
      ),
    );

    if (!mounted) return;

    if (resultado != null) {
      await _cargarProductos();

      if (!mounted) return;

      _mostrarMensaje(resultado);
    }
  }

  Future<void> _confirmarEliminacion(Producto producto) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Eliminar producto'),
          content: Text('¿Desea eliminar el producto "${producto.nombre}"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmar != true) return;

    setState(() {
      _eliminando = true;
    });

    try {
      final filas = await _database.eliminarProducto(producto.id!);

      if (filas == 0) {
        throw Exception('Producto no encontrado');
      }

      if (!mounted) return;

      await _cargarProductos();

      if (!mounted) return;

      _mostrarMensaje('Producto eliminado');
    } catch (e) {
      if (!mounted) return;

      _mostrarMensaje('No se pudo eliminar el producto.', error: true);
    } finally {
      if (mounted) {
        setState(() {
          _eliminando = false;
        });
      }
    }
  }

  Widget _construirContenido() {
    if (_cargando || _eliminando) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 60, color: Colors.red),
              const SizedBox(height: 16),
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _cargarProductos,
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    if (_productos.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 90,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            const Text(
              'No hay productos registrados',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Presione + para agregar un producto'),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _cargarProductos,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(top: 8, bottom: 90),
        itemCount: _productos.length,
        itemBuilder: (context, index) {
          final producto = _productos[index];

          return ProductoCard(
            producto: producto,
            onEditar: () => _abrirFormulario(producto: producto),
            onEliminar: () => _confirmarEliminacion(producto),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventario'),
        actions: [
          IconButton(
            onPressed: _cargando || _eliminando ? null : _cargarProductos,
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar listado',
          ),
        ],
      ),
      body: _construirContenido(),
      floatingActionButton: FloatingActionButton(
        onPressed: _cargando || _eliminando ? null : () => _abrirFormulario(),
        tooltip: 'Agregar producto',
        child: const Icon(Icons.add),
      ),
    );
  }
}

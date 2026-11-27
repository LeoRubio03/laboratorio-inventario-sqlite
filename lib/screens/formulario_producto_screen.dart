import 'package:flutter/material.dart';

import '../models/producto.dart';
import '../database/database_helper.dart';

class FormularioProductoScreen extends StatefulWidget {
  final Producto? producto;

  const FormularioProductoScreen({super.key, this.producto});

  @override
  State<FormularioProductoScreen> createState() =>
      _FormularioProductoScreenState();
}

class _FormularioProductoScreenState extends State<FormularioProductoScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _precioController = TextEditingController();
  final _cantidadController = TextEditingController();

  final _database = DatabaseHelper.instancia;

  bool _guardando = false;

  bool get _esEdicion => widget.producto != null;

  @override
  void initState() {
    super.initState();

    if (_esEdicion) {
      final producto = widget.producto!;

      _nombreController.text = producto.nombre;
      _descripcionController.text = producto.descripcion;
      _precioController.text = producto.precio.toString();
      _cantidadController.text = producto.cantidad.toString();
    }
  }

  Future<void> _guardarProducto() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _guardando = true;
    });

    final producto = Producto(
      id: widget.producto?.id,
      nombre: _nombreController.text.trim(),
      descripcion: _descripcionController.text.trim(),
      precio: double.parse(_precioController.text.trim()),
      cantidad: int.parse(_cantidadController.text.trim()),
    );

    try {
      if (_esEdicion) {
        final filas = await _database.actualizarProducto(producto);

        if (filas == 0) {
          throw Exception('No se encontró el producto');
        }
      } else {
        await _database.insertarProducto(producto);
      }

      if (!mounted) return;

      Navigator.pop(
        context,
        _esEdicion ? 'Producto actualizado' : 'Producto guardado',
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo guardar el producto. Intente nuevamente.'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _guardando = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    _precioController.dispose();
    _cantidadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_esEdicion ? 'Editar producto' : 'Nuevo producto'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.inventory_2_outlined, size: 70),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _nombreController,
                  decoration: const InputDecoration(
                    labelText: 'Nombre',
                    prefixIcon: Icon(Icons.shopping_bag_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'El nombre es obligatorio.';
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descripcionController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Descripción',
                    prefixIcon: Icon(Icons.description_outlined),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _precioController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Precio',
                    prefixIcon: Icon(Icons.attach_money),
                  ),
                  validator: (value) {
                    final precio = double.tryParse(value?.trim() ?? '');

                    if (precio == null || !precio.isFinite) {
                      return 'Ingrese un precio numérico.';
                    }

                    if (precio < 0) {
                      return 'El precio no puede ser negativo.';
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _cantidadController,
                  keyboardType: const TextInputType.numberWithOptions(
                    signed: true,
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Cantidad',
                    prefixIcon: Icon(Icons.numbers),
                  ),
                  validator: (value) {
                    final cantidad = int.tryParse(value?.trim() ?? '');

                    if (cantidad == null) {
                      return 'Ingrese una cantidad entera válida.';
                    }

                    if (cantidad < 0) {
                      return 'La cantidad no puede ser negativa.';
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 28),
                FilledButton.icon(
                  onPressed: _guardando ? null : _guardarProducto,
                  icon: _guardando
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save),
                  label: Text(
                    _guardando
                        ? 'Guardando...'
                        : _esEdicion
                        ? 'Actualizar'
                        : 'Guardar',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

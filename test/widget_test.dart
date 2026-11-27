import 'package:flutter_test/flutter_test.dart';
import 'package:inventario_sqlite/models/producto.dart';

void main() {
  test('Convertir Producto a mapa y recuperar sus datos', () {
    const producto = Producto(
      id: 1,
      nombre: 'Cuaderno',
      descripcion: 'Rayado',
      precio: 3.50,
      cantidad: 25,
    );

    final resultado = Producto.fromMap(producto.toMap());

    expect(resultado.id, 1);
    expect(resultado.nombre, 'Cuaderno');
    expect(resultado.descripcion, 'Rayado');
    expect(resultado.precio, 3.50);
    expect(resultado.cantidad, 25);
  });

  test('Modificar producto mediante copyWith', () {
    const producto = Producto(
      id: 1,
      nombre: 'Cuaderno',
      descripcion: 'Rayado',
      precio: 3.50,
      cantidad: 25,
    );

    final actualizado = producto.copyWith(precio: 4.00, cantidad: 20);

    expect(actualizado.id, 1);
    expect(actualizado.nombre, 'Cuaderno');
    expect(actualizado.precio, 4.00);
    expect(actualizado.cantidad, 20);
    expect(producto.precio, 3.50);
  });
}

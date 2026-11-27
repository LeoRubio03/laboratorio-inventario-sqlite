import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/producto.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instancia = DatabaseHelper._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _abrirBaseDatos();
    return _database!;
  }

  Future<Database> _abrirBaseDatos() async {
    try {
      final ruta = await getDatabasesPath();
      final path = join(ruta, 'inventario.db');

      return await openDatabase(path, version: 1, onCreate: _crearTabla);
    } catch (e) {
      throw Exception('Error al abrir la base de datos: $e');
    }
  }

  Future<void> _crearTabla(Database db, int version) async {
    await db.execute('''
      CREATE TABLE productos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        descripcion TEXT,
        precio REAL NOT NULL CHECK (precio >= 0),
        cantidad INTEGER NOT NULL CHECK (cantidad >= 0)
      )
    ''');
  }

  Future<int> insertarProducto(Producto producto) async {
    try {
      final db = await database;
      final datos = producto.toMap();

      datos.remove('id');

      return await db.insert('productos', datos);
    } catch (e) {
      throw Exception('Error al guardar el producto: $e');
    }
  }

  Future<List<Producto>> obtenerProductos() async {
    try {
      final db = await database;

      final resultados = await db.query(
        'productos',
        orderBy: 'nombre COLLATE NOCASE ASC',
      );

      return resultados.map(Producto.fromMap).toList();
    } catch (e) {
      throw Exception('Error al consultar los productos: $e');
    }
  }

  Future<int> actualizarProducto(Producto producto) async {
    try {
      if (producto.id == null) {
        throw Exception('El producto no tiene identificador');
      }

      final db = await database;
      final datos = producto.toMap();

      datos.remove('id');

      return await db.update(
        'productos',
        datos,
        where: 'id = ?',
        whereArgs: [producto.id],
      );
    } catch (e) {
      throw Exception('Error al actualizar el producto: $e');
    }
  }

  Future<int> eliminarProducto(int id) async {
    try {
      final db = await database;

      return await db.delete('productos', where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      throw Exception('Error al eliminar el producto: $e');
    }
  }
}

# Laboratorio Inventario - Flutter y SQLite

## 1. Información general

- **Estudiante:** Leo Alejandro Henriquez Rubio
- **Universidad:** Universidad Tecnológica de El Salvador (UTEC).
- **Carrera:** Ingeniería en Sistemas y Computación.
- **Asignatura:** Técnicas de Calidad de Software.
- **Modalidad:** Individual.
- **Fecha:** 26 de noviembre de 2026.
- **Repositorio:** https://github.com/LeoRubio03/laboratorio-inventario-sqlite

## 2. Objetivo del proyecto

Desarrollar una aplicación móvil de inventario utilizando Flutter, Dart y SQLite como sistema de almacenamiento local, aplicando buenas prácticas de programación, organización del código, validación de datos, manejo de errores y pruebas funcionales.

## 3. Descripción de la aplicación

Inventario es una aplicación móvil que permite administrar productos mediante operaciones CRUD: crear, consultar, actualizar y eliminar registros.

La información se almacena localmente utilizando SQLite, lo que permite conservar los datos después de cerrar completamente y volver a abrir la aplicación.

La aplicación cuenta con una interfaz gráfica sencilla, organizada y funcional, que facilita la administración de los productos.

## 4. Tecnologías utilizadas

- Flutter.
- Dart.
- SQLite.
- Sqflite.
- Path.
- Visual Studio Code.
- Android.
- Git.
- GitHub.

## 5. Requisitos para ejecutar el proyecto

- Flutter SDK instalado.
- Dart SDK.
- Android SDK.
- Visual Studio Code o Android Studio.
- Dispositivo Android con depuración USB habilitada o emulador Android.
- Git instalado.

## 6. Instrucciones de instalación

### Clonar el repositorio

    git clone https://github.com/LeoRubio03/laboratorio-inventario-sqlite.git

### Ingresar a la carpeta del proyecto

    cd laboratorio-inventario-sqlite

### Instalar las dependencias

    flutter pub get

### Verificar los dispositivos disponibles

    flutter devices

## 7. Ejecutar la aplicación

Conectar un dispositivo Android o iniciar un emulador y ejecutar:

    flutter run

La aplicación creará automáticamente la base de datos SQLite durante su primera ejecución.

## 8. Estructura del proyecto

    laboratorio-inventario-sqlite/
    ├── android/
    ├── ios/
    ├── lib/
    │   ├── main.dart
    │   ├── models/
    │   │   └── producto.dart
    │   ├── database/
    │   │   └── database_helper.dart
    │   ├── screens/
    │   │   ├── lista_productos_screen.dart
    │   │   └── formulario_producto_screen.dart
    │   └── widgets/
    │       └── producto_card.dart
    ├── docs/
    │   ├── evidencias/
    │   └── matriz_pruebas.md
    ├── test/
    │   └── widget_test.dart
    ├── pubspec.yaml
    ├── pubspec.lock
    ├── .gitignore
    └── README.md

## 9. Base de datos SQLite

La aplicación utiliza una base de datos local denominada `inventario.db`, administrada mediante el patrón Singleton.

La tabla `productos` está compuesta por los siguientes campos:

| Campo | Tipo de dato | Descripción |
|---|---|---|
| id | INTEGER | Identificador único autoincremental. |
| nombre | TEXT | Nombre obligatorio del producto. |
| descripcion | TEXT | Descripción opcional del producto. |
| precio | REAL | Precio mayor o igual a cero. |
| cantidad | INTEGER | Cantidad disponible mayor o igual a cero. |

La base de datos se crea automáticamente mediante el método `onCreate`.

## 10. Operaciones CRUD implementadas

| Operación | Método | Descripción |
|---|---|---|
| Create | insertarProducto() | Registra nuevos productos. |
| Read | obtenerProductos() | Consulta y ordena los productos alfabéticamente. |
| Update | actualizarProducto() | Modifica productos existentes. |
| Delete | eliminarProducto() | Elimina productos mediante su identificador. |

### Registrar productos

Permite ingresar el nombre, descripción, precio y cantidad mediante un formulario.

### Consultar productos

Muestra los productos almacenados mediante tarjetas organizadas alfabéticamente.

### Actualizar productos

Permite modificar los datos de un producto utilizando el mismo formulario de registro.

### Eliminar productos

Permite eliminar un producto mediante un diálogo de confirmación. Si el usuario cancela la operación, el producto permanece almacenado.

## 11. Validaciones implementadas

- El nombre del producto es obligatorio.
- El precio debe ser numérico.
- El precio no puede ser negativo.
- La cantidad debe ser un número entero.
- La cantidad no puede ser negativa.
- La descripción es opcional.
- Cuando la descripción está vacía, se muestra el mensaje «Sin descripción».

Estas validaciones permiten evitar el almacenamiento de información incorrecta.

## 12. Manejo de errores

Se implementaron bloques `try/catch` para gestionar errores durante las operaciones con SQLite.

También se utilizaron consultas parametrizadas mediante `whereArgs` para evitar la concatenación directa de valores en las sentencias SQL.

La aplicación utiliza mensajes SnackBar para notificar las operaciones exitosas y los errores que puedan ocurrir durante su funcionamiento.

## 13. Persistencia de la información

Los productos se almacenan en una base de datos SQLite dentro del dispositivo móvil.

Durante las pruebas se comprobó que los registros permanecen almacenados después de cerrar completamente la aplicación y volver a abrirla, conservando las modificaciones y eliminaciones realizadas anteriormente.

## 14. Pruebas funcionales

Se ejecutaron las 16 pruebas funcionales establecidas en las instrucciones del laboratorio.

| Indicador | Resultado |
|---|---:|
| Total de pruebas | 16 |
| Pruebas aprobadas | 16 |
| Pruebas fallidas | 0 |
| Porcentaje de aprobación | 100% |

Las pruebas permitieron comprobar las operaciones CRUD, las validaciones de datos, la confirmación de eliminación y la persistencia de la información.

[Consultar matriz de pruebas funcionales](docs/matriz_pruebas.md)

## 15. Pruebas unitarias y análisis estático

El proyecto incluye pruebas unitarias para comprobar la conversión de objetos Producto mediante los métodos `toMap()` y `fromMap()`, así como el funcionamiento del método `copyWith()`.

Para ejecutar las pruebas unitarias:

    flutter test

Para realizar el análisis estático del código:

    flutter analyze

## 16. Evidencias del laboratorio

Las evidencias corresponden a capturas reales obtenidas durante la ejecución de la aplicación en un dispositivo Android.

| Código | Evidencia |
|---|---|
| E1 | Inicialización de la base de datos. |
| E2 | Registro de productos. |
| E3 | Consulta de productos. |
| E4 | Actualización de productos. |
| E5 | Eliminación de productos. |
| E6 | Validaciones del formulario. |
| E7 | Persistencia de la información. |
| E8 | Matriz de pruebas funcionales. |

[Consultar carpeta de evidencias](docs/evidencias/)

## 17. Conclusiones

El desarrollo de este laboratorio permitió aplicar conocimientos de programación móvil mediante Flutter y Dart, utilizando SQLite como sistema de almacenamiento local.

La implementación de las operaciones CRUD permitió administrar productos de forma organizada, mientras que la separación de responsabilidades facilitó el mantenimiento y la comprensión del código.

Mediante las pruebas funcionales se comprobó el correcto funcionamiento de la aplicación, las validaciones de los datos ingresados y la persistencia de la información después de cerrar y volver a abrir la aplicación.

Finalmente, el uso de Git y GitHub permitió gestionar el código fuente, documentar las pruebas realizadas y organizar las evidencias correspondientes al desarrollo del laboratorio.

## 18. Repositorio de GitHub

https://github.com/LeoRubio03/laboratorio-inventario-sqlite

---

Proyecto desarrollado para la asignatura Técnicas de Calidad de Software de la Universidad Tecnológica de El Salvador, 2026.
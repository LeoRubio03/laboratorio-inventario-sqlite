# Matriz de pruebas funcionales

## Datos generales

- **Estudiante:** Leo Alejandro Henriquez Rubio
- **Asignatura:** Técnicas de Calidad de Software
- **Proyecto:** Inventario con Flutter y SQLite
- **Fecha:** 26 de noviembre de 2026
- **Plataforma:** Android
- **Tipo de pruebas:** Funcionales manuales

## Resultados de las pruebas

| ID | Resultado obtenido | Estado | Observaciones |
|---|---|---|---|
| P01 | Se mostró el mensaje «No hay productos registrados». | Aprobada | Base de datos inicializada correctamente. |
| P02 | Se registró el producto Cuaderno con precio de $3.50 y cantidad de 25 unidades. Se mostró el mensaje de confirmación. | Aprobada | Registro almacenado correctamente. |
| P03 | Se visualizaron el nombre, descripción, precio y cantidad del producto. | Aprobada | Consulta correcta de los datos. |
| P04 | Se registraron cuatro productos y se mostraron ordenados alfabéticamente. | Aprobada | Ordenamiento correcto. |
| P05 | Se modificó el precio del Cuaderno a $4.00 y la cantidad a 20 unidades. | Aprobada | Los cambios se reflejaron en el listado. |
| P06 | Se eliminó el producto Regla después de confirmar la operación. | Aprobada | Se mostró el mensaje de confirmación. |
| P07 | Se canceló la eliminación del producto Lápiz. | Aprobada | El producto permaneció almacenado. |
| P08 | Se mostró el mensaje «El nombre es obligatorio». | Aprobada | Se impidió guardar el registro. |
| P09 | Se mostró el mensaje «Ingrese un precio numérico». | Aprobada | Se rechazaron los valores no numéricos. |
| P10 | Se mostró el mensaje «El precio no puede ser negativo». | Aprobada | Se impidió almacenar un precio negativo. |
| P11 | Se rechazaron las cantidades 2.5 y -1, mostrando los mensajes correspondientes. | Aprobada | Validación de números enteros y valores negativos. |
| P12 | Se registró un producto sin descripción y se mostró «Sin descripción». | Aprobada | El campo descripción es opcional. |
| P13 | Se cerró completamente la aplicación desde las aplicaciones recientes. | Aprobada | Cierre correcto de la aplicación. |
| P14 | Se abrió nuevamente la aplicación y se recuperaron los productos almacenados. | Aprobada | Recuperación correcta de los registros. |
| P15 | Los datos almacenados antes y después del reinicio coincidieron. | Aprobada | Persistencia de SQLite comprobada. |
| P16 | Se eliminaron todos los productos y se reinició la aplicación. Se mostró el mensaje de lista vacía. | Aprobada | Eliminación y persistencia comprobadas. |

## Resumen de resultados

| Indicador | Resultado |
|---|---:|
| Total de pruebas | 16 |
| Pruebas aprobadas | 16 |
| Pruebas fallidas | 0 |
| Porcentaje de aprobación | 100% |

## Evidencias

Las capturas obtenidas durante la ejecución de las pruebas se encuentran en la carpeta [evidencias](./evidencias/).

## Conclusión

Las pruebas funcionales permitieron comprobar el funcionamiento de las operaciones CRUD, las validaciones de datos y la persistencia de la información mediante SQLite.

La aplicación respondió correctamente a los escenarios evaluados, incluyendo el registro, consulta, actualización y eliminación de productos, así como el cierre y reapertura de la aplicación.
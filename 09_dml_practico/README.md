# 09 — DML práctico: INSERT, UPDATE y DELETE

Esta carpeta utiliza una tabla independiente llamada `clubes` para que los estudiantes practiquen sin modificar las tablas principales de CampusPlay.

## Orden de ejecución

1. `00_preparar_laboratorio.sql`
2. `01_insert_basico.sql`
3. `02_update_basico.sql`
4. `03_delete_seguro.sql`
5. `04_crud_integrado.sql`
6. `05_practica_estudiante.sql`
7. `06_reiniciar_laboratorio.sql`, solamente cuando se quiera comenzar de nuevo.

## Ideas clave para explicar

- `INSERT` crea registros.
- `SELECT` permite revisar información.
- `UPDATE` modifica registros existentes.
- `DELETE` elimina registros.
- `WHERE` determina qué filas serán afectadas.
- `RETURNING` muestra la fila insertada, modificada o eliminada.
- Antes de un `UPDATE` o `DELETE`, se debe probar la condición mediante un `SELECT`.
- `BEGIN`, `COMMIT` y `ROLLBACK` permiten controlar cambios.

Todos los archivos contienen comentarios que explican qué hace cada bloque y qué resultado se espera.

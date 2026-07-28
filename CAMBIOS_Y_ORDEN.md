# CampusPlay SQL — corrección para Supabase desde la carpeta 09

## Causa del error 42703

El proyecto ya contiene una tabla principal llamada `public.clubes`, creada en `03_ddl`, cuya estructura utiliza la columna `estado` y no la columna booleana `activo`. Además, la tabla `inscripciones_clubes` mantiene una clave foránea hacia `public.clubes`.

El archivo anterior de `09_dml_practico` utilizaba `CREATE TABLE IF NOT EXISTS clubes`. Como la tabla ya existía, PostgreSQL no recreaba ni modificaba su estructura. Después, el `INSERT` intentaba usar una columna `activo` inexistente y producía el error `42703`.

## Corrección aplicada

- El laboratorio DML utiliza ahora una tabla independiente: `public.clubes_dml`.
- Ningún archivo desde la carpeta 09 modifica, trunca ni elimina `public.clubes`.
- Todos los nombres de tabla están calificados con el esquema `public`.
- Los scripts de preparación eliminan y recrean solamente sus tablas de laboratorio para evitar estructuras antiguas incompatibles.
- Las vistas administrativas se crean con `security_invoker = true`.
- La prueba de RLS explica correctamente que un `DELETE` sin política normalmente afecta cero filas.
- La limpieza de roles comprueba que los roles existan antes de eliminarlos.
- La auditoría utiliza el `id_pago` exacto creado durante la demostración.

## Requisito previo

Antes de las carpetas 09 a 13 deben haberse ejecutado, en este orden:

1. `00_setup/01_crear_tablas.sql`
2. `00_setup/02_insertar_datos.sql`
3. `00_setup/03_verificar_instalacion.sql`

## Orden recomendado

### Carpeta 09 — DML

1. `09_dml_practico/00_preparar_laboratorio.sql`
2. `09_dml_practico/01_insert_basico.sql`
3. `09_dml_practico/02_update_basico.sql`
4. `09_dml_practico/03_delete_seguro.sql`
5. `09_dml_practico/04_crud_integrado.sql`
6. `09_dml_practico/05_practica_estudiante.sql`
7. Para reiniciar: `09_dml_practico/06_reiniciar_laboratorio.sql`

### Carpeta 10 — Transacciones

1. `10_transacciones/00_preparar_cuentas.sql`
2. `10_transacciones/01_rollback.sql`
3. `10_transacciones/05_reiniciar_cuentas.sql`
4. `10_transacciones/02_commit.sql`
5. `10_transacciones/05_reiniciar_cuentas.sql`
6. `10_transacciones/03_savepoint.sql`
7. `10_transacciones/05_reiniciar_cuentas.sql`
8. `10_transacciones/04_error_controlado.sql`

### Carpeta 11 — Administración

Ejecute del archivo 01 al 07. Use el archivo 08 solamente para limpiar el laboratorio.

### Carpeta 12 — RLS

Ejecute del archivo 00 al 03. Use el archivo 04 solamente al finalizar.

### Carpeta 13

Contiene actividades sin resolver. Las respuestas están en `soluciones_docente`.

## Verificación rápida

Ejecute `VERIFICAR_CORRECCION.sql`. Debe mostrar dos tablas distintas:

- `public.clubes`: tabla original del proyecto.
- `public.clubes_dml`: tabla independiente del laboratorio, con la columna `activo`.

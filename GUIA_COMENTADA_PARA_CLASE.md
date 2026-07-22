# Guía comentada para enseñar las nuevas prácticas

## Requisito previo

El proyecto CampusPlay debe estar instalado ejecutando:

1. `00_setup/01_crear_tablas.sql`
2. `00_setup/02_insertar_datos.sql`
3. `00_setup/03_verificar_instalacion.sql`

## Sesión 1: INSERT, UPDATE y DELETE

Carpeta: `09_dml_practico`

1. Prepare la tabla `clubes`.
2. Explique cómo leer la estructura de un `INSERT`.
3. Muestre `RETURNING`.
4. Antes de `UPDATE`, ejecute un `SELECT` con el mismo `WHERE`.
5. Repita la regla antes de `DELETE`.
6. Muestre un `DELETE` dentro de `BEGIN` y `ROLLBACK`.
7. Termine con la práctica del estudiante.

Idea central: **el WHERE determina qué filas se modifican o eliminan**.

## Sesión 2: Transacciones

Carpeta: `10_transacciones`

1. Cree las cuentas.
2. Muestre una transferencia con `ROLLBACK`.
3. Reinicie los datos.
4. Muestre la misma idea con `COMMIT`.
5. Explique `SAVEPOINT`.
6. Demuestre el error causado por `CHECK (saldo >= 0)`.

Idea central: **una transacción agrupa operaciones que deben completarse juntas**.

## Sesión 3: Administración básica

Carpeta: `11_administracion_supabase`

1. Consulte metadatos.
2. Explique índices y `EXPLAIN ANALYZE`.
3. Cree vistas.
4. Asigne privilegios a roles de demostración.
5. Active la auditoría de pagos.
6. Revise estadísticas.
7. Explore respaldos desde el panel.
8. Limpie los objetos de laboratorio.

Idea central: **administrar no significa solamente crear tablas; también implica seguridad, rendimiento, seguimiento y recuperación**.

## Sesión 4: Seguridad RLS

Carpeta: `12_seguridad_rls`

1. Cree avisos públicos y privados.
2. Active RLS.
3. Cree políticas.
4. Simule el rol `anon`.
5. Simule el rol `authenticated`.
6. Compare los resultados.

Idea central: **dos usuarios pueden consultar la misma tabla y ver filas diferentes**.

## Recomendación para el docente

Antes de la clase, ejecute cada carpeta en un proyecto Supabase de prueba. Los scripts están diseñados para poder reiniciarse o limpiarse, pero algunas opciones de monitoreo y respaldo pueden variar según el plan y la configuración del proyecto.

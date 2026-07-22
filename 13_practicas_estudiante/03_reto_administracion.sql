-- ============================================================================
-- RETO 3 - ADMINISTRACIÓN BÁSICA
--
-- OBJETIVO:
-- Consultar metadatos, crear un índice, analizar una consulta y crear una vista.
--
-- PREPARACIÓN:
-- La base CampusPlay debe estar creada con sus datos.
-- ============================================================================


-- 1. Consulte todas las tablas del esquema public.
-- Pista: information_schema.tables.




-- 2. Consulte las columnas de la tabla estudiantes.
-- Muestre nombre, tipo de dato y si permite NULL.




-- 3. Consulte las claves y restricciones de la tabla matriculas.




-- 4. Cree un índice llamado idx_estudiantes_estado_practica
-- sobre la columna estudiantes.estado.




-- 5. Use EXPLAIN ANALYZE para revisar:
-- SELECT * FROM estudiantes WHERE estado = 'Activo';




-- 6. Cree una vista llamada vista_estudiantes_becados.
-- Debe mostrar id, nombre, apellido, promedio y ciudad.




-- 7. Consulte diez registros de la vista.




-- 8. Elimine el índice y la vista creados en la práctica.



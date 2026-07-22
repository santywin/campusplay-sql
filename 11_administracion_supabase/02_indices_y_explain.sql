-- ============================================================================
-- CAMPUSPLAY SQL - ÍNDICES Y EXPLAIN ANALYZE
-- Archivo: 02_indices_y_explain.sql
--
-- OBJETIVO:
-- Comprender para qué sirve un índice y cómo revisar el plan de ejecución
-- de una consulta.
--
-- IMPORTANTE:
-- Un índice puede acelerar búsquedas, pero también ocupa espacio y genera
-- trabajo adicional durante INSERT, UPDATE y DELETE.
-- ============================================================================


-- --------------------------------------------------------------------------
-- 1. REVISAR EL PLAN ANTES DE CREAR EL ÍNDICE
-- --------------------------------------------------------------------------

-- EXPLAIN muestra cómo PostgreSQL planea ejecutar la consulta.
-- ANALYZE ejecuta realmente la consulta y mide el tiempo.
-- BUFFERS muestra información de páginas de memoria/disco utilizadas.
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM estudiantes
WHERE ciudad = 'Cuenca';


-- En tablas pequeñas es normal observar "Seq Scan".
-- Significa que PostgreSQL revisó la tabla de manera secuencial.
-- Esto no necesariamente es un problema cuando existen pocos registros.


-- --------------------------------------------------------------------------
-- 2. CREAR ÍNDICES
-- --------------------------------------------------------------------------

-- Este índice puede ayudar en consultas que filtran por ciudad.
CREATE INDEX IF NOT EXISTS idx_estudiantes_ciudad
ON estudiantes (ciudad);

-- Este índice puede ayudar en consultas que filtran pagos por estado.
CREATE INDEX IF NOT EXISTS idx_pagos_estado
ON pagos (estado);

-- Este índice puede ayudar a buscar eventos por fecha.
CREATE INDEX IF NOT EXISTS idx_eventos_fecha
ON eventos (fecha_evento);


-- --------------------------------------------------------------------------
-- 3. REVISAR NUEVAMENTE EL PLAN
-- --------------------------------------------------------------------------

EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM estudiantes
WHERE ciudad = 'Cuenca';


-- El motor puede continuar usando Seq Scan porque CampusPlay tiene pocos datos.
-- PostgreSQL decide automáticamente si utilizar el índice o no.


-- --------------------------------------------------------------------------
-- 4. COMPROBAR LOS ÍNDICES CREADOS
-- --------------------------------------------------------------------------

SELECT
    tablename,
    indexname
FROM pg_indexes
WHERE schemaname = 'public'
  AND indexname LIKE 'idx_%'
ORDER BY tablename, indexname;


-- PREGUNTA PARA LA CLASE:
-- ¿Por qué no sería conveniente crear un índice para cada columna?

-- ============================================================================
-- CAMPUSPLAY SQL - INSPECCIÓN DE LA BASE DE DATOS
-- Archivo: 01_inspeccionar_base.sql
--
-- OBJETIVO:
-- Consultar información sobre la estructura interna de la base de datos.
--
-- En PostgreSQL existen catálogos y vistas del sistema que describen:
-- - tablas,
-- - columnas,
-- - tipos de datos,
-- - restricciones,
-- - índices,
-- - tamaño ocupado.
--
-- Estas consultas no modifican la base; únicamente muestran información.
-- ============================================================================


-- --------------------------------------------------------------------------
-- 1. LISTAR LAS TABLAS DEL ESQUEMA PUBLIC
-- --------------------------------------------------------------------------

-- information_schema.tables contiene información de tablas y vistas.
SELECT
    table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;


-- --------------------------------------------------------------------------
-- 2. REVISAR COLUMNAS Y TIPOS DE DATOS
-- --------------------------------------------------------------------------

-- ordinal_position indica el orden de la columna.
-- is_nullable informa si la columna permite valores NULL.
SELECT
    table_name,
    ordinal_position,
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
ORDER BY table_name, ordinal_position;


-- --------------------------------------------------------------------------
-- 3. REVISAR CLAVES Y RESTRICCIONES
-- --------------------------------------------------------------------------

-- PRIMARY KEY identifica cada fila.
-- FOREIGN KEY crea relaciones entre tablas.
-- UNIQUE evita valores repetidos.
SELECT
    tc.table_name,
    tc.constraint_name,
    tc.constraint_type,
    kcu.column_name
FROM information_schema.table_constraints AS tc
LEFT JOIN information_schema.key_column_usage AS kcu
       ON tc.constraint_name = kcu.constraint_name
      AND tc.table_schema = kcu.table_schema
WHERE tc.table_schema = 'public'
  AND tc.constraint_type IN ('PRIMARY KEY', 'FOREIGN KEY', 'UNIQUE')
ORDER BY tc.table_name, tc.constraint_type, kcu.column_name;


-- --------------------------------------------------------------------------
-- 4. LISTAR LOS ÍNDICES
-- --------------------------------------------------------------------------

-- pg_indexes contiene la definición de los índices.
-- PostgreSQL crea automáticamente índices para las claves primarias y UNIQUE.
SELECT
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;


-- --------------------------------------------------------------------------
-- 5. CONSULTAR EL TAMAÑO APROXIMADO DE LAS TABLAS
-- --------------------------------------------------------------------------

-- pg_total_relation_size incluye tabla, índices y otros datos asociados.
-- pg_size_pretty transforma bytes en una medida legible, por ejemplo kB o MB.
SELECT
    relname AS tabla,
    pg_size_pretty(pg_total_relation_size(relid)) AS tamano_total
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC;


-- ACTIVIDAD:
-- Identifique cuál es la tabla más grande y explique por qué podría ocupar
-- más espacio que las demás.

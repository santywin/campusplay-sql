-- ============================================================================
-- CAMPUSPLAY SQL - VERIFICACIÓN DE LA CORRECCIÓN
-- ============================================================================

-- Deben existir como tablas distintas. La tabla clubes_dml aparecerá después
-- de ejecutar 09_dml_practico/00_preparar_laboratorio.sql.
SELECT
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_name IN ('clubes', 'clubes_dml')
ORDER BY table_name;

-- La tabla clubes_dml debe incluir la columna activo de tipo boolean.
SELECT
    table_name,
    ordinal_position,
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name IN ('clubes', 'clubes_dml')
ORDER BY table_name, ordinal_position;

-- Verificación funcional del laboratorio DML.
SELECT
    id_club,
    nombre,
    tipo,
    fecha_creacion,
    activo
FROM public.clubes_dml
ORDER BY id_club;

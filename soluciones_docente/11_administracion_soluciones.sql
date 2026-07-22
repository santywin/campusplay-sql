-- ============================================================================
-- SOLUCIONES SUGERIDAS - ADMINISTRACIÓN BÁSICA
-- Archivo exclusivo para el docente.
-- ============================================================================


-- 1. Listar tablas.
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;


-- 2. Columnas de estudiantes.
SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'estudiantes'
ORDER BY ordinal_position;


-- 3. Restricciones de matriculas.
SELECT
    tc.constraint_name,
    tc.constraint_type,
    kcu.column_name
FROM information_schema.table_constraints AS tc
LEFT JOIN information_schema.key_column_usage AS kcu
       ON tc.constraint_name = kcu.constraint_name
      AND tc.table_schema = kcu.table_schema
WHERE tc.table_schema = 'public'
  AND tc.table_name = 'matriculas';


-- 4. Crear índice.
CREATE INDEX IF NOT EXISTS idx_estudiantes_estado_practica
ON estudiantes (estado);


-- 5. Revisar plan.
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM estudiantes
WHERE estado = 'Activo';


-- 6. Crear vista.
CREATE OR REPLACE VIEW vista_estudiantes_becados AS
SELECT
    id_estudiante,
    nombre,
    apellido,
    promedio,
    ciudad
FROM estudiantes
WHERE beca = TRUE;


-- 7. Consultar vista.
SELECT *
FROM vista_estudiantes_becados
LIMIT 10;


-- 8. Limpiar.
DROP VIEW IF EXISTS vista_estudiantes_becados;
DROP INDEX IF EXISTS idx_estudiantes_estado_practica;

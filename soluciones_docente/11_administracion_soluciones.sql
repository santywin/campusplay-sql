-- ============================================================================
-- SOLUCIONES SUGERIDAS - ADMINISTRACIÓN BÁSICA
-- ============================================================================

-- 1. Tablas.
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- 2. Columnas de estudiantes.
SELECT column_name, data_type, is_nullable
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
      AND tc.table_name = kcu.table_name
WHERE tc.table_schema = 'public'
  AND tc.table_name = 'matriculas'
ORDER BY tc.constraint_type, kcu.ordinal_position;

-- 4. Índice.
CREATE INDEX IF NOT EXISTS idx_estudiantes_estado_practica
ON public.estudiantes (estado);

-- 5. Plan.
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM public.estudiantes
WHERE estado = 'Activo';

-- 6. Vista segura.
CREATE OR REPLACE VIEW public.vista_estudiantes_becados
WITH (security_invoker = true) AS
SELECT
    id_estudiante,
    nombre,
    apellido,
    promedio,
    ciudad
FROM public.estudiantes
WHERE beca = TRUE;

-- 7. Consulta.
SELECT *
FROM public.vista_estudiantes_becados
ORDER BY promedio DESC NULLS LAST
LIMIT 10;

-- 8. Limpieza.
DROP VIEW IF EXISTS public.vista_estudiantes_becados;
DROP INDEX IF EXISTS public.idx_estudiantes_estado_practica;

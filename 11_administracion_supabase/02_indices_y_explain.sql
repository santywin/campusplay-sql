-- ============================================================================
-- CAMPUSPLAY SQL - ÍNDICES Y EXPLAIN ANALYZE
-- Archivo: 02_indices_y_explain.sql
-- ============================================================================

-- Plan antes de crear el índice.
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM public.estudiantes
WHERE ciudad = 'Cuenca';

-- Índices del laboratorio.
CREATE INDEX IF NOT EXISTS idx_estudiantes_ciudad
ON public.estudiantes (ciudad);

CREATE INDEX IF NOT EXISTS idx_pagos_estado
ON public.pagos (estado);

CREATE INDEX IF NOT EXISTS idx_eventos_fecha
ON public.eventos (fecha_evento);

-- Plan después de crear el índice.
-- En una tabla pequeña PostgreSQL todavía puede preferir Seq Scan.
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM public.estudiantes
WHERE ciudad = 'Cuenca';

SELECT
    tablename,
    indexname
FROM pg_catalog.pg_indexes
WHERE schemaname = 'public'
  AND indexname IN (
      'idx_estudiantes_ciudad',
      'idx_pagos_estado',
      'idx_eventos_fecha'
  )
ORDER BY tablename, indexname;

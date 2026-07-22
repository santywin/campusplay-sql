-- EXPLAIN ANALYZE permite observar cómo PostgreSQL ejecuta una consulta.
-- En tablas pequeñas es normal que el motor prefiera un recorrido secuencial.

EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM estudiantes
WHERE ciudad = 'Cuenca';

-- Crear índices sobre columnas usadas con frecuencia en filtros.
CREATE INDEX IF NOT EXISTS idx_estudiantes_ciudad
ON estudiantes (ciudad);

CREATE INDEX IF NOT EXISTS idx_pagos_estado
ON pagos (estado);

CREATE INDEX IF NOT EXISTS idx_eventos_fecha
ON eventos (fecha_evento);

-- Volver a revisar el plan.
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM estudiantes
WHERE ciudad = 'Cuenca';

-- Verificar los índices creados.
SELECT tablename, indexname
FROM pg_indexes
WHERE schemaname = 'public'
  AND indexname LIKE 'idx_%'
ORDER BY tablename, indexname;

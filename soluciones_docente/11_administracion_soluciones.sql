-- SOLUCIÓN SUGERIDA: reto de administración.

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public' AND table_type = 'BASE TABLE'
ORDER BY table_name;

SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_schema = 'public' AND table_name = 'estudiantes'
ORDER BY ordinal_position;

SELECT tc.constraint_name, tc.constraint_type, kcu.column_name
FROM information_schema.table_constraints tc
LEFT JOIN information_schema.key_column_usage kcu
  ON tc.constraint_name = kcu.constraint_name
 AND tc.table_schema = kcu.table_schema
WHERE tc.table_schema = 'public' AND tc.table_name = 'matriculas';

CREATE INDEX IF NOT EXISTS idx_estudiantes_estado_practica
ON estudiantes (estado);

EXPLAIN (ANALYZE, BUFFERS)
SELECT * FROM estudiantes WHERE estado = 'Activo';

CREATE OR REPLACE VIEW vista_estudiantes_becados AS
SELECT id_estudiante, nombre, apellido, promedio, ciudad
FROM estudiantes
WHERE beca = TRUE;

SELECT * FROM vista_estudiantes_becados LIMIT 10;

DROP VIEW IF EXISTS vista_estudiantes_becados;
DROP INDEX IF EXISTS idx_estudiantes_estado_practica;

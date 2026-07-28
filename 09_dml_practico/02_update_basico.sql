-- ============================================================================
-- CAMPUSPLAY SQL - UPDATE BÁSICO
-- Archivo: 02_update_basico.sql
-- Requisito: ejecutar los archivos 00 y 01.
-- ============================================================================
-- Regla: antes de UPDATE, pruebe el mismo WHERE mediante SELECT.

-- 1. Revisar el registro que será modificado.
SELECT *
FROM public.clubes_dml
WHERE nombre = 'Club SQL';

-- 2. Modificar una columna.
UPDATE public.clubes_dml
SET tipo = 'Tecnológico'
WHERE nombre = 'Club SQL'
RETURNING *;

-- 3. Revisar antes de modificar varias columnas.
SELECT *
FROM public.clubes_dml
WHERE nombre = 'Club de Ajedrez';

-- 4. Modificar varias columnas.
UPDATE public.clubes_dml
SET
    activo = FALSE,
    fecha_creacion = CURRENT_DATE
WHERE nombre = 'Club de Ajedrez'
RETURNING *;

-- 5. Revisar qué filas coinciden con el UPDATE múltiple.
SELECT *
FROM public.clubes_dml
WHERE tipo = 'Académico';

-- 6. Activar todos los clubes académicos.
UPDATE public.clubes_dml
SET activo = TRUE
WHERE tipo = 'Académico'
RETURNING *;

-- Verificación final.
SELECT *
FROM public.clubes_dml
ORDER BY id_club;

-- ADVERTENCIA:
-- UPDATE public.clubes_dml SET activo = FALSE;
-- modificaría todas las filas porque no contiene WHERE.

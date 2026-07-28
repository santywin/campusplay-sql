-- ============================================================================
-- CAMPUSPLAY SQL - DELETE SEGURO
-- Archivo: 03_delete_seguro.sql
-- Requisito: ejecutar los archivos 00, 01 y 02.
-- ============================================================================
-- Regla: antes de DELETE, pruebe el mismo WHERE mediante SELECT.

-- 1. Comprobar la fila que será eliminada.
SELECT *
FROM public.clubes_dml
WHERE nombre = 'Club de Ajedrez';

-- 2. Eliminar una fila específica.
DELETE FROM public.clubes_dml
WHERE nombre = 'Club de Ajedrez'
RETURNING *;

-- 3. Probar un DELETE temporal dentro de una transacción.
BEGIN;

DELETE FROM public.clubes_dml
WHERE tipo = 'Tecnológico'
RETURNING *;

-- Dentro de la transacción ya no aparecen temporalmente esos registros.
SELECT *
FROM public.clubes_dml
ORDER BY id_club;

-- Deshacer el DELETE temporal.
ROLLBACK;

-- Los clubes tecnológicos deben aparecer nuevamente.
SELECT *
FROM public.clubes_dml
ORDER BY id_club;

-- ADVERTENCIA:
-- DELETE FROM public.clubes_dml;
-- eliminaría todos los registros de esta tabla.

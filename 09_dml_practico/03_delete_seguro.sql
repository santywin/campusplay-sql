-- DELETE: eliminar registros.
-- Nunca ejecute DELETE sin comprobar primero la condición WHERE.

-- 1. Comprobar qué registro será eliminado.
SELECT *
FROM clubes
WHERE nombre = 'Club de Ajedrez';

-- 2. Eliminar únicamente el registro seleccionado.
DELETE FROM clubes
WHERE nombre = 'Club de Ajedrez'
RETURNING *;

-- 3. Demostración segura de un DELETE amplio.
-- La eliminación se deshace con ROLLBACK.
BEGIN;

DELETE FROM clubes
WHERE tipo = 'Tecnológico';

SELECT * FROM clubes ORDER BY id_club;

ROLLBACK;

-- Los registros vuelven a aparecer.
SELECT * FROM clubes ORDER BY id_club;

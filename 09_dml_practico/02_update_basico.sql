-- UPDATE: modificar registros existentes.
-- Regla de seguridad: primero comprobar el WHERE con SELECT.

-- 1. Revisar el registro antes de modificarlo.
SELECT *
FROM clubes
WHERE nombre = 'Club SQL';

-- 2. Modificar un registro específico.
UPDATE clubes
SET tipo = 'Tecnológico'
WHERE nombre = 'Club SQL'
RETURNING *;

-- 3. Modificar más de una columna.
UPDATE clubes
SET activo = FALSE,
    fecha_creacion = CURRENT_DATE
WHERE nombre = 'Club de Ajedrez'
RETURNING *;

-- 4. Actualizar varios registros que cumplan una condición.
UPDATE clubes
SET activo = TRUE
WHERE tipo = 'Académico'
RETURNING *;

SELECT * FROM clubes ORDER BY id_club;

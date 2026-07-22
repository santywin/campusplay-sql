-- Práctica integrada de INSERT, UPDATE y DELETE.
-- CRUD significa crear, consultar, actualizar y eliminar.

BEGIN;

-- CREATE: insertar.
INSERT INTO clubes (nombre, tipo)
VALUES ('Club Temporal', 'Académico')
RETURNING *;

-- READ: consultar.
SELECT *
FROM clubes
WHERE nombre = 'Club Temporal';

-- UPDATE: actualizar.
UPDATE clubes
SET nombre = 'Club de Bases de Datos',
    tipo = 'Tecnológico'
WHERE nombre = 'Club Temporal'
RETURNING *;

-- DELETE: eliminar.
DELETE FROM clubes
WHERE nombre = 'Club de Bases de Datos'
RETURNING *;

-- Se confirma la transacción.
COMMIT;

SELECT * FROM clubes ORDER BY id_club;

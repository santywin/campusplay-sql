-- Simular operaciones con el rol authenticated.

BEGIN;
SET LOCAL ROLE authenticated;

-- Debe mostrar avisos publicados y no publicados.
SELECT id_aviso, titulo, publicado
FROM avisos_rls
ORDER BY id_aviso;

-- Insertar un aviso temporal.
INSERT INTO avisos_rls (titulo, contenido, publicado)
VALUES ('Aviso temporal', 'Creado durante la práctica.', FALSE)
RETURNING *;

-- Actualizar el aviso temporal.
UPDATE avisos_rls
SET publicado = TRUE
WHERE titulo = 'Aviso temporal'
RETURNING *;

-- No existe una política DELETE. Esta prueba debe fallar si se descomenta.
-- DELETE FROM avisos_rls WHERE titulo = 'Aviso temporal';

-- Se deshacen los cambios para poder repetir la práctica.
ROLLBACK;

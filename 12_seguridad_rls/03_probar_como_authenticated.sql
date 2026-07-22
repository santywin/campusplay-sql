-- ============================================================================
-- CAMPUSPLAY SQL - PRUEBA CON EL ROL AUTHENTICATED
-- Archivo: 03_probar_como_authenticated.sql
--
-- OBJETIVO:
-- Simular operaciones de un usuario autenticado.
--
-- RESULTADO ESPERADO:
-- - Puede leer avisos públicos y privados.
-- - Puede insertar.
-- - Puede actualizar.
-- - No puede eliminar porque no existe una política DELETE.
-- ============================================================================


BEGIN;


-- Simular el rol utilizado por usuarios autenticados de Supabase.
SET LOCAL ROLE authenticated;


-- --------------------------------------------------------------------------
-- 1. CONSULTAR TODOS LOS AVISOS
-- --------------------------------------------------------------------------

SELECT
    id_aviso,
    titulo,
    publicado
FROM avisos_rls
ORDER BY id_aviso;


-- --------------------------------------------------------------------------
-- 2. INSERTAR UN AVISO TEMPORAL
-- --------------------------------------------------------------------------

INSERT INTO avisos_rls (
    titulo,
    contenido,
    publicado
)
VALUES (
    'Aviso temporal',
    'Creado durante la práctica.',
    FALSE
)
RETURNING *;


-- --------------------------------------------------------------------------
-- 3. ACTUALIZAR EL AVISO
-- --------------------------------------------------------------------------

UPDATE avisos_rls
SET publicado = TRUE
WHERE titulo = 'Aviso temporal'
RETURNING *;


-- --------------------------------------------------------------------------
-- 4. PRUEBA OPCIONAL DE DELETE
-- --------------------------------------------------------------------------
--
-- Esta sentencia debe fallar porque no creamos una política para DELETE.
--
-- DELETE FROM avisos_rls
-- WHERE titulo = 'Aviso temporal';


-- Deshacer el INSERT y UPDATE para que la práctica pueda repetirse.
ROLLBACK;

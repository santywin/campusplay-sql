-- ============================================================================
-- CAMPUSPLAY SQL - PRUEBA CON EL ROL ANON
-- Archivo: 02_probar_como_anon.sql
--
-- OBJETIVO:
-- Simular lo que podría ver un usuario público no autenticado.
--
-- RESULTADO ESPERADO:
-- El rol anon debe ver únicamente los avisos donde publicado = TRUE.
-- ============================================================================


-- Abrimos una transacción para que el cambio temporal de rol no permanezca.
BEGIN;


-- SET LOCAL ROLE cambia el rol solamente dentro de esta transacción.
SET LOCAL ROLE anon;


-- Esta consulta pasa por las políticas RLS.
SELECT
    id_aviso,
    titulo,
    publicado
FROM avisos_rls
ORDER BY id_aviso;


-- Deben aparecer:
-- - Inicio de clases
-- - Jornada académica
--
-- No debe aparecer:
-- - Mantenimiento interno


-- --------------------------------------------------------------------------
-- PRUEBA OPCIONAL DE ERROR
-- --------------------------------------------------------------------------
--
-- Quite los comentarios únicamente para demostrar el bloqueo.
-- El rol anon no recibió permiso INSERT.
--
-- INSERT INTO avisos_rls (
--     titulo,
--     contenido,
--     publicado
-- )
-- VALUES (
--     'Aviso no permitido',
--     'Esta operación debe fallar.',
--     TRUE
-- );


-- ROLLBACK cierra la transacción y devuelve el rol original.
ROLLBACK;

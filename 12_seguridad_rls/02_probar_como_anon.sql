-- Simular una consulta con el rol público anon.

BEGIN;
SET LOCAL ROLE anon;

-- Debe mostrar solamente los avisos publicados.
SELECT id_aviso, titulo, publicado
FROM avisos_rls
ORDER BY id_aviso;

-- PRUEBA OPCIONAL:
-- Quite los comentarios. El INSERT debe fallar porque anon no tiene permiso.
-- INSERT INTO avisos_rls (titulo, contenido, publicado)
-- VALUES ('Aviso no permitido', 'Prueba', TRUE);

ROLLBACK;

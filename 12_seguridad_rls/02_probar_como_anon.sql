-- ============================================================================
-- CAMPUSPLAY SQL - PRUEBA COMO ANON
-- Archivo: 02_probar_como_anon.sql
-- ============================================================================

BEGIN;
SET LOCAL ROLE anon;

-- Debe mostrar únicamente los dos avisos publicados.
SELECT
    id_aviso,
    titulo,
    publicado
FROM public.avisos_rls
ORDER BY id_aviso;

-- Prueba opcional: anon no tiene GRANT INSERT, por lo que esta sentencia sí
-- produce un error de permisos. Ejecútela por separado si desea demostrarlo.
-- INSERT INTO public.avisos_rls (titulo, contenido, publicado)
-- VALUES ('Aviso no permitido', 'Debe fallar por falta de permiso.', TRUE);

ROLLBACK;

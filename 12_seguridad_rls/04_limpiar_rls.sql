-- ============================================================================
-- CAMPUSPLAY SQL - LIMPIEZA DEL LABORATORIO RLS
-- Archivo: 04_limpiar_rls.sql
--
-- OBJETIVO:
-- Eliminar la tabla utilizada para las pruebas de seguridad.
--
-- No modifica ninguna tabla principal de CampusPlay.
-- ============================================================================


-- Volver al rol original en caso de que exista una simulación activa.
RESET ROLE;


-- DROP TABLE elimina también sus políticas RLS.
DROP TABLE IF EXISTS avisos_rls;

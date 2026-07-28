-- ============================================================================
-- CAMPUSPLAY SQL - LIMPIEZA DEL LABORATORIO RLS
-- Archivo: 04_limpiar_rls.sql
-- ============================================================================

RESET ROLE;
DROP TABLE IF EXISTS public.avisos_rls CASCADE;

SELECT 'Laboratorio RLS eliminado' AS resultado;

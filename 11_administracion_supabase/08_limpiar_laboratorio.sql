-- ============================================================================
-- CAMPUSPLAY SQL - LIMPIEZA DEL LABORATORIO DE ADMINISTRACIÓN
-- Archivo: 08_limpiar_laboratorio.sql
--
-- OBJETIVO:
-- Eliminar únicamente los objetos creados en las prácticas 02 a 05.
--
-- CUÁNDO EJECUTAR:
-- Al terminar todas las demostraciones o antes de comenzar nuevamente.
--
-- IMPORTANTE:
-- No elimina las tablas principales de CampusPlay.
-- ============================================================================


-- --------------------------------------------------------------------------
-- 1. ELIMINAR OBJETOS DE AUDITORÍA
-- --------------------------------------------------------------------------

DROP TRIGGER IF EXISTS trg_auditoria_pagos ON pagos;
DROP FUNCTION IF EXISTS registrar_auditoria_pagos();
DROP TABLE IF EXISTS auditoria_pagos;


-- --------------------------------------------------------------------------
-- 2. ELIMINAR VISTAS
-- --------------------------------------------------------------------------

DROP VIEW IF EXISTS vista_estudiantes_activos;
DROP VIEW IF EXISTS vista_pagos_pendientes;
DROP VIEW IF EXISTS vista_resumen_carreras;


-- --------------------------------------------------------------------------
-- 3. ELIMINAR ÍNDICES CREADOS EN EL LABORATORIO
-- --------------------------------------------------------------------------

DROP INDEX IF EXISTS idx_estudiantes_ciudad;
DROP INDEX IF EXISTS idx_pagos_estado;
DROP INDEX IF EXISTS idx_eventos_fecha;


-- --------------------------------------------------------------------------
-- 4. RETIRAR PRIVILEGIOS DE LOS ROLES
-- --------------------------------------------------------------------------

REVOKE ALL PRIVILEGES
ON ALL TABLES IN SCHEMA public
FROM campusplay_lector;

REVOKE ALL PRIVILEGES
ON ALL TABLES IN SCHEMA public
FROM campusplay_editor;

REVOKE ALL PRIVILEGES
ON ALL SEQUENCES IN SCHEMA public
FROM campusplay_lector;

REVOKE ALL PRIVILEGES
ON ALL SEQUENCES IN SCHEMA public
FROM campusplay_editor;

REVOKE USAGE
ON SCHEMA public
FROM campusplay_lector, campusplay_editor;


-- --------------------------------------------------------------------------
-- 5. ELIMINAR LOS ROLES DE DEMOSTRACIÓN
-- --------------------------------------------------------------------------

DROP ROLE IF EXISTS campusplay_lector;
DROP ROLE IF EXISTS campusplay_editor;


-- Al finalizar no debería aparecer ningún error.

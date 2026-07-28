-- ============================================================================
-- CAMPUSPLAY SQL - LIMPIEZA DEL LABORATORIO DE ADMINISTRACIÓN
-- Archivo: 08_limpiar_laboratorio.sql
-- ============================================================================
-- No elimina las tablas principales de CampusPlay.

-- 1. Auditoría.
DROP TRIGGER IF EXISTS trg_auditoria_pagos ON public.pagos;
DROP FUNCTION IF EXISTS public.registrar_auditoria_pagos();
DROP TABLE IF EXISTS public.auditoria_pagos;

-- 2. Vistas.
DROP VIEW IF EXISTS public.vista_estudiantes_activos;
DROP VIEW IF EXISTS public.vista_pagos_pendientes;
DROP VIEW IF EXISTS public.vista_resumen_carreras;
DROP VIEW IF EXISTS public.vista_estudiantes_becados;

-- 3. Índices.
DROP INDEX IF EXISTS public.idx_estudiantes_ciudad;
DROP INDEX IF EXISTS public.idx_pagos_estado;
DROP INDEX IF EXISTS public.idx_eventos_fecha;
DROP INDEX IF EXISTS public.idx_estudiantes_estado_practica;

-- 4. Roles. Se comprueba su existencia para que el archivo pueda repetirse.
DO $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM pg_catalog.pg_roles WHERE rolname = 'campusplay_lector'
    ) THEN
        EXECUTE 'DROP OWNED BY campusplay_lector';
        EXECUTE 'DROP ROLE campusplay_lector';
    END IF;

    IF EXISTS (
        SELECT 1 FROM pg_catalog.pg_roles WHERE rolname = 'campusplay_editor'
    ) THEN
        EXECUTE 'DROP OWNED BY campusplay_editor';
        EXECUTE 'DROP ROLE campusplay_editor';
    END IF;
END
$$;

SELECT 'Limpieza del laboratorio de administración completada' AS resultado;

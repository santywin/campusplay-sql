-- ============================================================================
-- CAMPUSPLAY SQL - ROLES Y PRIVILEGIOS
-- Archivo: 04_roles_y_privilegios.sql
--
-- OBJETIVO:
-- Crear roles de demostración y asignarles permisos diferentes.
--
-- CONCEPTOS:
-- - Rol: identidad o grupo de permisos dentro de PostgreSQL.
-- - Privilegio: acción permitida, por ejemplo SELECT o UPDATE.
-- - GRANT: concede un permiso.
-- - REVOKE: retira un permiso.
-- - NOLOGIN: el rol no puede iniciar sesión directamente.
--
-- IMPORTANTE:
-- Estos roles son académicos y no crean usuarios reales ni contraseñas.
-- ============================================================================


-- --------------------------------------------------------------------------
-- 1. CREAR LOS ROLES SOLO SI NO EXISTEN
-- --------------------------------------------------------------------------

-- PostgreSQL no incluye CREATE ROLE IF NOT EXISTS.
-- Por eso usamos un bloque DO para comprobar su existencia.
DO $$
BEGIN

    -- Rol lector: pensado para consultas.
    IF NOT EXISTS (
        SELECT 1
        FROM pg_roles
        WHERE rolname = 'campusplay_lector'
    ) THEN
        CREATE ROLE campusplay_lector NOLOGIN;
    END IF;

    -- Rol editor: pensado para consultar y modificar ciertos datos.
    IF NOT EXISTS (
        SELECT 1
        FROM pg_roles
        WHERE rolname = 'campusplay_editor'
    ) THEN
        CREATE ROLE campusplay_editor NOLOGIN;
    END IF;

END
$$;


-- --------------------------------------------------------------------------
-- 2. PERMITIR EL USO DEL ESQUEMA PUBLIC
-- --------------------------------------------------------------------------

-- USAGE permite encontrar y utilizar los objetos dentro del esquema.
GRANT USAGE ON SCHEMA public
TO campusplay_lector, campusplay_editor;


-- --------------------------------------------------------------------------
-- 3. PERMISOS DEL ROL LECTOR
-- --------------------------------------------------------------------------

-- El lector puede consultar estas tablas.
GRANT SELECT
ON carreras, estudiantes, materias, eventos
TO campusplay_lector;

-- Aseguramos que no pueda insertar, actualizar ni eliminar.
REVOKE INSERT, UPDATE, DELETE
ON carreras, estudiantes, materias, eventos
FROM campusplay_lector;


-- --------------------------------------------------------------------------
-- 4. PERMISOS DEL ROL EDITOR
-- --------------------------------------------------------------------------

-- El editor puede consultar, insertar y actualizar eventos.
GRANT SELECT, INSERT, UPDATE
ON eventos
TO campusplay_editor;

-- No permitimos que elimine eventos.
REVOKE DELETE
ON eventos
FROM campusplay_editor;

-- La tabla eventos utiliza SERIAL.
-- Para insertar un nuevo identificador, el rol necesita usar la secuencia.
GRANT USAGE, SELECT
ON SEQUENCE eventos_id_evento_seq
TO campusplay_editor;


-- --------------------------------------------------------------------------
-- 5. REVISAR LOS PRIVILEGIOS ASIGNADOS
-- --------------------------------------------------------------------------

SELECT
    grantee,
    table_name,
    privilege_type
FROM information_schema.role_table_grants
WHERE grantee IN ('campusplay_lector', 'campusplay_editor')
ORDER BY grantee, table_name, privilege_type;


-- PARA DISCUTIR:
-- Esta práctica aplica el principio de mínimo privilegio:
-- cada rol recibe únicamente los permisos necesarios.

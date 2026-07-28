-- ============================================================================
-- CAMPUSPLAY SQL - ROLES Y PRIVILEGIOS
-- Archivo: 04_roles_y_privilegios.sql
-- ============================================================================
-- Los roles son NOLOGIN: representan grupos académicos de permisos y no
-- contienen contraseñas.

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_catalog.pg_roles WHERE rolname = 'campusplay_lector'
    ) THEN
        CREATE ROLE campusplay_lector NOLOGIN;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM pg_catalog.pg_roles WHERE rolname = 'campusplay_editor'
    ) THEN
        CREATE ROLE campusplay_editor NOLOGIN;
    END IF;
END
$$;

GRANT USAGE ON SCHEMA public
TO campusplay_lector, campusplay_editor;

-- Lector: solo consulta.
GRANT SELECT
ON TABLE
    public.carreras,
    public.estudiantes,
    public.materias,
    public.eventos
TO campusplay_lector;

REVOKE INSERT, UPDATE, DELETE
ON TABLE
    public.carreras,
    public.estudiantes,
    public.materias,
    public.eventos
FROM campusplay_lector;

-- Editor: consulta, inserta y actualiza eventos; no elimina.
GRANT SELECT, INSERT, UPDATE
ON TABLE public.eventos
TO campusplay_editor;

REVOKE DELETE
ON TABLE public.eventos
FROM campusplay_editor;

GRANT USAGE, SELECT
ON SEQUENCE public.eventos_id_evento_seq
TO campusplay_editor;

-- Verificación de privilegios de tabla.
SELECT
    grantee,
    table_schema,
    table_name,
    privilege_type
FROM information_schema.role_table_grants
WHERE grantee IN ('campusplay_lector', 'campusplay_editor')
ORDER BY grantee, table_name, privilege_type;

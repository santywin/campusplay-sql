-- Roles de demostración SIN LOGIN.
-- No se crean contraseñas ni usuarios reales.

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'campusplay_lector') THEN
        CREATE ROLE campusplay_lector NOLOGIN;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'campusplay_editor') THEN
        CREATE ROLE campusplay_editor NOLOGIN;
    END IF;
END
$$;

GRANT USAGE ON SCHEMA public TO campusplay_lector, campusplay_editor;

-- El lector puede consultar, pero no modificar.
GRANT SELECT ON carreras, estudiantes, materias, eventos
TO campusplay_lector;

REVOKE INSERT, UPDATE, DELETE ON carreras, estudiantes, materias, eventos
FROM campusplay_lector;

-- El editor puede consultar, insertar y actualizar eventos.
GRANT SELECT, INSERT, UPDATE ON eventos
TO campusplay_editor;

REVOKE DELETE ON eventos
FROM campusplay_editor;

-- Permiso para usar la secuencia SERIAL al insertar eventos.
GRANT USAGE, SELECT ON SEQUENCE eventos_id_evento_seq
TO campusplay_editor;

-- Revisar los privilegios asignados.
SELECT grantee, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE grantee IN ('campusplay_lector', 'campusplay_editor')
ORDER BY grantee, table_name, privilege_type;

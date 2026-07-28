-- ============================================================================
-- CAMPUSPLAY SQL - PREPARACIÓN DEL LABORATORIO RLS
-- Archivo: 00_crear_tabla_avisos.sql
-- ============================================================================

DROP TABLE IF EXISTS public.avisos_rls CASCADE;

CREATE TABLE public.avisos_rls (
    id_aviso SERIAL PRIMARY KEY,
    titulo VARCHAR(120) NOT NULL,
    contenido TEXT NOT NULL,
    publicado BOOLEAN NOT NULL DEFAULT FALSE,
    fecha_creacion TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

INSERT INTO public.avisos_rls (titulo, contenido, publicado) VALUES
('Inicio de clases', 'Las clases comienzan el lunes.', TRUE),
('Mantenimiento interno', 'Aviso visible únicamente para usuarios autenticados.', FALSE),
('Jornada académica', 'Inscripciones abiertas.', TRUE);

-- GRANT permite la operación; RLS decidirá posteriormente qué filas.
GRANT USAGE ON SCHEMA public TO anon, authenticated;

GRANT SELECT
ON TABLE public.avisos_rls
TO anon, authenticated;

GRANT INSERT, UPDATE, DELETE
ON TABLE public.avisos_rls
TO authenticated;

GRANT USAGE, SELECT
ON SEQUENCE public.avisos_rls_id_aviso_seq
TO authenticated;

SELECT *
FROM public.avisos_rls
ORDER BY id_aviso;

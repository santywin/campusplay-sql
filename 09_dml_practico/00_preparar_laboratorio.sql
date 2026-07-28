-- ============================================================================
-- CAMPUSPLAY SQL - PREPARACIÓN DEL LABORATORIO DML
-- Archivo: 00_preparar_laboratorio.sql
-- Compatible con Supabase / PostgreSQL
-- ============================================================================
-- IMPORTANTE:
-- La tabla principal public.clubes pertenece a la carpeta 03_ddl y NO se toca.
-- Esta práctica utiliza public.clubes_dml para evitar conflictos de estructura
-- y de claves foráneas.
-- ============================================================================

-- Eliminar únicamente una versión anterior de la tabla del laboratorio.
-- CASCADE es seguro aquí porque clubes_dml es un objeto exclusivo de práctica.
DROP TABLE IF EXISTS public.clubes_dml CASCADE;

-- Crear una tabla independiente para INSERT, UPDATE y DELETE.
CREATE TABLE public.clubes_dml (
    id_club SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    tipo VARCHAR(50) NOT NULL
        CHECK (tipo IN ('Académico', 'Tecnológico', 'Deportivo', 'Cultural', 'Bienestar')),
    fecha_creacion DATE NOT NULL DEFAULT CURRENT_DATE,
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

-- Datos iniciales del laboratorio.
INSERT INTO public.clubes_dml (nombre, tipo) VALUES
('Club de Programación', 'Académico'),
('Club de Robótica', 'Tecnológico'),
('Club de Fútbol', 'Deportivo');

-- Comprobación.
SELECT
    id_club,
    nombre,
    tipo,
    fecha_creacion,
    activo
FROM public.clubes_dml
ORDER BY id_club;

-- RESULTADO ESPERADO:
-- Tres registros con id_club 1, 2 y 3; todos con activo = TRUE.

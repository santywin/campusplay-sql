-- ============================================================================
-- CAMPUSPLAY SQL - REINICIAR LABORATORIO DML
-- Archivo: 06_reiniciar_laboratorio.sql
-- ============================================================================
-- Solo modifica public.clubes_dml. No modifica la tabla original public.clubes.

TRUNCATE TABLE public.clubes_dml RESTART IDENTITY;

INSERT INTO public.clubes_dml (nombre, tipo) VALUES
('Club de Programación', 'Académico'),
('Club de Robótica', 'Tecnológico'),
('Club de Fútbol', 'Deportivo');

SELECT *
FROM public.clubes_dml
ORDER BY id_club;

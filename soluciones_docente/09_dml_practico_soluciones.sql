-- ============================================================================
-- SOLUCIONES SUGERIDAS - DML PRÁCTICO
-- Tabla correcta: public.clubes_dml
-- ============================================================================

INSERT INTO public.clubes_dml (nombre, tipo)
VALUES ('Club de Ciencia de Datos', 'Académico');

INSERT INTO public.clubes_dml (nombre, tipo) VALUES
('Club de Música', 'Cultural'),
('Club de Ciberseguridad', 'Tecnológico');

SELECT *
FROM public.clubes_dml
ORDER BY nombre;

SELECT *
FROM public.clubes_dml
WHERE nombre = 'Club de Ciencia de Datos';

UPDATE public.clubes_dml
SET tipo = 'Tecnológico'
WHERE nombre = 'Club de Ciencia de Datos'
RETURNING *;

UPDATE public.clubes_dml
SET activo = FALSE
WHERE nombre = 'Club de Música'
RETURNING *;

SELECT *
FROM public.clubes_dml
WHERE nombre = 'Club de Música';

DELETE FROM public.clubes_dml
WHERE nombre = 'Club de Música'
RETURNING *;

SELECT *
FROM public.clubes_dml
ORDER BY id_club;

-- ============================================================================
-- CAMPUSPLAY SQL - CRUD INTEGRADO
-- Archivo: 04_crud_integrado.sql
-- ============================================================================
-- C = CREATE (INSERT), R = READ (SELECT), U = UPDATE, D = DELETE.

BEGIN;

-- CREATE
INSERT INTO public.clubes_dml (nombre, tipo)
VALUES ('Club Temporal', 'Académico')
RETURNING *;

-- READ
SELECT *
FROM public.clubes_dml
WHERE nombre = 'Club Temporal';

-- UPDATE
UPDATE public.clubes_dml
SET
    nombre = 'Club de Bases de Datos',
    tipo = 'Tecnológico'
WHERE nombre = 'Club Temporal'
RETURNING *;

-- DELETE
DELETE FROM public.clubes_dml
WHERE nombre = 'Club de Bases de Datos'
RETURNING *;

COMMIT;

-- El registro temporal no debe aparecer porque fue creado y eliminado.
SELECT *
FROM public.clubes_dml
ORDER BY id_club;

-- ============================================================================
-- CAMPUSPLAY SQL - PRÁCTICA CRUD INTEGRADA
-- Archivo: 04_crud_integrado.sql
--
-- OBJETIVO:
-- Ejecutar las cuatro operaciones básicas sobre datos:
--
-- C = CREATE  -> INSERT
-- R = READ    -> SELECT
-- U = UPDATE  -> UPDATE
-- D = DELETE  -> DELETE
--
-- La práctica se realiza dentro de una transacción para mostrar un proceso
-- completo y controlado.
-- ============================================================================


-- BEGIN inicia la transacción.
BEGIN;


-- --------------------------------------------------------------------------
-- C: CREATE - CREAR UN REGISTRO
-- --------------------------------------------------------------------------

INSERT INTO clubes (nombre, tipo)
VALUES ('Club Temporal', 'Académico')
RETURNING *;


-- --------------------------------------------------------------------------
-- R: READ - CONSULTAR EL REGISTRO
-- --------------------------------------------------------------------------

SELECT *
FROM clubes
WHERE nombre = 'Club Temporal';


-- --------------------------------------------------------------------------
-- U: UPDATE - MODIFICAR EL REGISTRO
-- --------------------------------------------------------------------------

UPDATE clubes
SET
    nombre = 'Club de Bases de Datos',
    tipo = 'Tecnológico'
WHERE nombre = 'Club Temporal'
RETURNING *;


-- --------------------------------------------------------------------------
-- D: DELETE - ELIMINAR EL REGISTRO
-- --------------------------------------------------------------------------

DELETE FROM clubes
WHERE nombre = 'Club de Bases de Datos'
RETURNING *;


-- COMMIT confirma todos los cambios realizados dentro de la transacción.
COMMIT;


-- Como el registro fue insertado y eliminado dentro de la misma operación,
-- no aparecerá en el resultado final.
SELECT *
FROM clubes
ORDER BY id_club;


-- PARA DISCUTIR EN CLASE:
-- ¿Qué ocurriría si reemplazamos COMMIT por ROLLBACK?
-- Se desharían las cuatro operaciones realizadas desde BEGIN.

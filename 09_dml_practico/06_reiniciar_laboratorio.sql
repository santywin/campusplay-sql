-- ============================================================================
-- CAMPUSPLAY SQL - REINICIAR LABORATORIO DML
-- Archivo: 06_reiniciar_laboratorio.sql
--
-- OBJETIVO:
-- Dejar la tabla clubes en su estado inicial para repetir la práctica.
--
-- CUÁNDO USARLO:
-- - Cuando desea comenzar nuevamente.
-- - Cuando un estudiante ejecutó sentencias incorrectas.
-- - Antes de realizar una demostración en clase.
--
-- ADVERTENCIA:
-- Este archivo elimina todos los registros actuales de la tabla clubes.
-- ============================================================================


-- Vaciar la tabla y reiniciar el contador de la clave primaria.
TRUNCATE TABLE clubes RESTART IDENTITY;


-- Volver a insertar los tres registros iniciales.
INSERT INTO clubes (nombre, tipo) VALUES
('Club de Programación', 'Académico'),
('Club de Robótica', 'Tecnológico'),
('Club de Fútbol', 'Deportivo');


-- Comprobar que el laboratorio quedó listo.
SELECT *
FROM clubes
ORDER BY id_club;

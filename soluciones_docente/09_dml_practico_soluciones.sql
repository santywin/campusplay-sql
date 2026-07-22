-- ============================================================================
-- SOLUCIONES SUGERIDAS - DML PRÁCTICO
-- Archivo exclusivo para el docente.
-- ============================================================================


-- Ejercicio 1: insertar un club.
INSERT INTO clubes (nombre, tipo)
VALUES ('Club de Ciencia de Datos', 'Académico');


-- Ejercicio 2: insertar dos clubes en una sola sentencia.
INSERT INTO clubes (nombre, tipo) VALUES
('Club de Música', 'Cultural'),
('Club de Ciberseguridad', 'Tecnológico');


-- Ejercicio 3: consultar y ordenar.
SELECT *
FROM clubes
ORDER BY nombre;


-- Ejercicio 4: comprobar y actualizar.
SELECT *
FROM clubes
WHERE nombre = 'Club de Ciencia de Datos';

UPDATE clubes
SET tipo = 'Tecnológico'
WHERE nombre = 'Club de Ciencia de Datos'
RETURNING *;


-- Ejercicio 5: desactivar un club.
UPDATE clubes
SET activo = FALSE
WHERE nombre = 'Club de Música'
RETURNING *;


-- Ejercicio 6: comprobar y eliminar.
SELECT *
FROM clubes
WHERE nombre = 'Club de Música';

DELETE FROM clubes
WHERE nombre = 'Club de Música'
RETURNING *;


-- Resultado final.
SELECT *
FROM clubes
ORDER BY id_club;

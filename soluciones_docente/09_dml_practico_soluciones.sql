-- SOLUCIONES SUGERIDAS: práctica DML.

INSERT INTO clubes (nombre, tipo)
VALUES ('Club de Ciencia de Datos', 'Académico');

INSERT INTO clubes (nombre, tipo) VALUES
('Club de Música', 'Cultural'),
('Club de Ciberseguridad', 'Tecnológico');

SELECT * FROM clubes ORDER BY nombre;

SELECT * FROM clubes WHERE nombre = 'Club de Ciencia de Datos';
UPDATE clubes
SET tipo = 'Tecnológico'
WHERE nombre = 'Club de Ciencia de Datos';

UPDATE clubes
SET activo = FALSE
WHERE nombre = 'Club de Música';

SELECT * FROM clubes WHERE nombre = 'Club de Música';
DELETE FROM clubes
WHERE nombre = 'Club de Música';

SELECT * FROM clubes ORDER BY id_club;

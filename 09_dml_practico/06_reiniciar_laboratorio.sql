-- Reinicia únicamente la tabla de laboratorio DML.

TRUNCATE TABLE clubes RESTART IDENTITY;

INSERT INTO clubes (nombre, tipo) VALUES
('Club de Programación', 'Académico'),
('Club de Robótica', 'Tecnológico'),
('Club de Fútbol', 'Deportivo');

SELECT * FROM clubes ORDER BY id_club;

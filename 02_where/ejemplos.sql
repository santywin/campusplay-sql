-- WHERE y operadores
SELECT * FROM estudiantes WHERE ciudad = 'Cuenca';
SELECT * FROM estudiantes WHERE promedio >= 8;
SELECT * FROM estudiantes WHERE ciudad IN ('Cuenca','Quito');
SELECT * FROM estudiantes WHERE promedio BETWEEN 7 AND 8.5;
SELECT * FROM estudiantes WHERE apellido LIKE 'C%';
SELECT * FROM estudiantes WHERE telefono IS NULL;
SELECT * FROM estudiantes WHERE beca = TRUE AND promedio >= 8;

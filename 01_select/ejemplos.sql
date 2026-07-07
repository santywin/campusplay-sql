-- SELECT básico
SELECT * FROM estudiantes;
SELECT nombre, apellido, ciudad FROM estudiantes;
SELECT DISTINCT ciudad FROM estudiantes;
SELECT nombre || ' ' || apellido AS estudiante FROM estudiantes;
SELECT nombre, apellido, promedio FROM estudiantes ORDER BY promedio DESC LIMIT 10;

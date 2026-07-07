-- HAVING
SELECT ciudad, COUNT(*) AS total
FROM estudiantes
GROUP BY ciudad
HAVING COUNT(*) >= 10;

SELECT id_carrera, ROUND(AVG(promedio),2) AS promedio
FROM estudiantes
GROUP BY id_carrera
HAVING AVG(promedio) >= 7.5;

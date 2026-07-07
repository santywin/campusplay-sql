-- CTE con WITH
WITH promedio_carrera AS (
    SELECT id_carrera, ROUND(AVG(promedio),2) AS promedio
    FROM estudiantes
    GROUP BY id_carrera
)
SELECT c.nombre, pc.promedio
FROM promedio_carrera pc
JOIN carreras c ON pc.id_carrera = c.id_carrera
ORDER BY pc.promedio DESC;

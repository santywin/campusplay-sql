-- GROUP BY
SELECT ciudad, COUNT(*) AS total_estudiantes
FROM estudiantes
GROUP BY ciudad
ORDER BY total_estudiantes DESC;

SELECT id_carrera, ROUND(AVG(promedio),2) AS promedio_carrera
FROM estudiantes
GROUP BY id_carrera;

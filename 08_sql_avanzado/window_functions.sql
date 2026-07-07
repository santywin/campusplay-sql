-- Funciones ventana
SELECT e.nombre, e.apellido, c.nombre AS carrera, e.promedio,
       RANK() OVER (PARTITION BY e.id_carrera ORDER BY e.promedio DESC) AS ranking_en_carrera
FROM estudiantes e
JOIN carreras c ON e.id_carrera = c.id_carrera
ORDER BY c.nombre, ranking_en_carrera;

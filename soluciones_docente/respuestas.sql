-- Soluciones para el docente

-- Reto 1
SELECT *
FROM estudiantes
WHERE estado = 'Activo'
  AND beca = TRUE
  AND promedio > 8
  AND ciudad IN ('Cuenca','Quito');

-- Reto 2
SELECT e.nombre, e.apellido, c.nombre AS carrera, m.nombre AS materia,
       d.nombre || ' ' || d.apellido AS docente, ca.nota_final
FROM calificaciones ca
JOIN matriculas ma ON ca.id_matricula = ma.id_matricula
JOIN estudiantes e ON ma.id_estudiante = e.id_estudiante
JOIN carreras c ON e.id_carrera = c.id_carrera
JOIN materias m ON ma.id_materia = m.id_materia
LEFT JOIN docentes d ON ma.id_docente = d.id_docente
WHERE ca.nota_final < 7
ORDER BY ca.nota_final ASC;

-- Reto 3.1
SELECT c.nombre, COUNT(*) AS total
FROM estudiantes e JOIN carreras c ON e.id_carrera = c.id_carrera
GROUP BY c.nombre ORDER BY total DESC;

-- Reto 3.2
SELECT c.nombre, ROUND(AVG(e.promedio),2) AS promedio
FROM estudiantes e JOIN carreras c ON e.id_carrera = c.id_carrera
GROUP BY c.nombre ORDER BY promedio DESC;

-- Reto 3.3
SELECT concepto, SUM(monto) AS total
FROM pagos
WHERE estado = 'Pagado'
GROUP BY concepto ORDER BY total DESC;

-- Reto 3.4
SELECT m.nombre, COUNT(*) AS matriculados
FROM matriculas ma JOIN materias m ON ma.id_materia = m.id_materia
GROUP BY m.nombre ORDER BY matriculados DESC;

-- Reto 3.5
SELECT ev.nombre, COUNT(*) FILTER (WHERE pe.asistencia = TRUE) AS asistentes
FROM eventos ev LEFT JOIN participaciones_eventos pe ON ev.id_evento = pe.id_evento
GROUP BY ev.nombre ORDER BY asistentes DESC;

-- Reto 3.6
SELECT e.nombre, e.apellido, SUM(p.monto) AS deuda
FROM estudiantes e JOIN pagos p ON e.id_estudiante = p.id_estudiante
WHERE p.estado = 'Pendiente'
GROUP BY e.nombre, e.apellido ORDER BY deuda DESC;

-- Reto 3.7
SELECT l.titulo, COUNT(*) AS prestamos
FROM prestamos_libros pl JOIN libros l ON pl.id_libro = l.id_libro
GROUP BY l.titulo ORDER BY prestamos DESC;

-- Reto 3.8
SELECT * FROM (
    SELECT e.nombre, e.apellido, c.nombre AS carrera, e.promedio,
           RANK() OVER (PARTITION BY c.nombre ORDER BY e.promedio DESC) AS ranking
    FROM estudiantes e JOIN carreras c ON e.id_carrera = c.id_carrera
) x
WHERE ranking <= 5
ORDER BY carrera, ranking;

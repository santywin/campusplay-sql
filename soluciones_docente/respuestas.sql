-- Soluciones para el docente - consultas de carpetas anteriores.

-- Reto 1
SELECT *
FROM public.estudiantes
WHERE estado = 'Activo'
  AND beca = TRUE
  AND promedio > 8
  AND ciudad IN ('Cuenca', 'Quito');

-- Reto 2
SELECT
    e.nombre,
    e.apellido,
    c.nombre AS carrera,
    m.nombre AS materia,
    d.nombre || ' ' || d.apellido AS docente,
    ca.nota_final
FROM public.calificaciones AS ca
JOIN public.matriculas AS ma ON ca.id_matricula = ma.id_matricula
JOIN public.estudiantes AS e ON ma.id_estudiante = e.id_estudiante
JOIN public.carreras AS c ON e.id_carrera = c.id_carrera
JOIN public.materias AS m ON ma.id_materia = m.id_materia
LEFT JOIN public.docentes AS d ON ma.id_docente = d.id_docente
WHERE ca.nota_final < 7
ORDER BY ca.nota_final ASC;

-- Reto 3.1
SELECT c.id_carrera, c.nombre, COUNT(*) AS total
FROM public.estudiantes AS e
JOIN public.carreras AS c ON e.id_carrera = c.id_carrera
GROUP BY c.id_carrera, c.nombre
ORDER BY total DESC;

-- Reto 3.2
SELECT c.id_carrera, c.nombre, ROUND(AVG(e.promedio), 2) AS promedio
FROM public.estudiantes AS e
JOIN public.carreras AS c ON e.id_carrera = c.id_carrera
GROUP BY c.id_carrera, c.nombre
ORDER BY promedio DESC;

-- Reto 3.3
SELECT concepto, SUM(monto) AS total
FROM public.pagos
WHERE estado = 'Pagado'
GROUP BY concepto
ORDER BY total DESC;

-- Reto 3.4
SELECT m.id_materia, m.nombre, COUNT(*) AS matriculados
FROM public.matriculas AS ma
JOIN public.materias AS m ON ma.id_materia = m.id_materia
GROUP BY m.id_materia, m.nombre
ORDER BY matriculados DESC;

-- Reto 3.5
SELECT
    ev.id_evento,
    ev.nombre,
    COUNT(*) FILTER (WHERE pe.asistencia = TRUE) AS asistentes
FROM public.eventos AS ev
LEFT JOIN public.participaciones_eventos AS pe
       ON ev.id_evento = pe.id_evento
GROUP BY ev.id_evento, ev.nombre
ORDER BY asistentes DESC;

-- Reto 3.6
SELECT
    e.id_estudiante,
    e.nombre,
    e.apellido,
    SUM(p.monto) AS deuda
FROM public.estudiantes AS e
JOIN public.pagos AS p ON e.id_estudiante = p.id_estudiante
WHERE p.estado = 'Pendiente'
GROUP BY e.id_estudiante, e.nombre, e.apellido
ORDER BY deuda DESC;

-- Reto 3.7
SELECT l.id_libro, l.titulo, COUNT(*) AS prestamos
FROM public.prestamos_libros AS pl
JOIN public.libros AS l ON pl.id_libro = l.id_libro
GROUP BY l.id_libro, l.titulo
ORDER BY prestamos DESC;

-- Reto 3.8
SELECT *
FROM (
    SELECT
        e.id_estudiante,
        e.nombre,
        e.apellido,
        c.nombre AS carrera,
        e.promedio,
        RANK() OVER (
            PARTITION BY c.id_carrera
            ORDER BY e.promedio DESC NULLS LAST
        ) AS ranking
    FROM public.estudiantes AS e
    JOIN public.carreras AS c ON e.id_carrera = c.id_carrera
) AS ranking_carrera
WHERE ranking <= 5
ORDER BY carrera, ranking, apellido, nombre;

-- JOIN con varias tablas
SELECT e.nombre, e.apellido, m.nombre AS materia, d.nombre || ' ' || d.apellido AS docente, ca.nota_final
FROM matriculas ma
JOIN estudiantes e ON ma.id_estudiante = e.id_estudiante
JOIN materias m ON ma.id_materia = m.id_materia
LEFT JOIN docentes d ON ma.id_docente = d.id_docente
LEFT JOIN calificaciones ca ON ma.id_matricula = ca.id_matricula
ORDER BY e.apellido, e.nombre;

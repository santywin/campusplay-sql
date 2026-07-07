-- LEFT JOIN
SELECT e.nombre, e.apellido, p.estado, p.monto
FROM estudiantes e
LEFT JOIN pagos p ON e.id_estudiante = p.id_estudiante
ORDER BY e.id_estudiante;

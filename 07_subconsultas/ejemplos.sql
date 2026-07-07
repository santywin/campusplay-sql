-- Subconsultas
SELECT nombre, apellido, promedio
FROM estudiantes
WHERE promedio > (SELECT AVG(promedio) FROM estudiantes);

SELECT nombre, apellido
FROM estudiantes e
WHERE EXISTS (
    SELECT 1 FROM pagos p
    WHERE p.id_estudiante = e.id_estudiante
      AND p.estado = 'Pendiente'
);

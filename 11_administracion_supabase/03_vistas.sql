-- Una vista guarda una consulta con un nombre reutilizable.

CREATE OR REPLACE VIEW vista_estudiantes_activos AS
SELECT
    e.id_estudiante,
    e.nombre,
    e.apellido,
    e.ciudad,
    e.promedio,
    c.nombre AS carrera
FROM estudiantes e
LEFT JOIN carreras c ON c.id_carrera = e.id_carrera
WHERE e.estado = 'Activo';

CREATE OR REPLACE VIEW vista_pagos_pendientes AS
SELECT
    p.id_pago,
    e.nombre,
    e.apellido,
    p.concepto,
    p.monto,
    p.estado
FROM pagos p
JOIN estudiantes e ON e.id_estudiante = p.id_estudiante
WHERE p.estado = 'Pendiente';

CREATE OR REPLACE VIEW vista_resumen_carreras AS
SELECT
    c.nombre AS carrera,
    COUNT(e.id_estudiante) AS total_estudiantes,
    ROUND(AVG(e.promedio), 2) AS promedio_carrera
FROM carreras c
LEFT JOIN estudiantes e ON e.id_carrera = c.id_carrera
GROUP BY c.id_carrera, c.nombre;

SELECT * FROM vista_estudiantes_activos LIMIT 10;
SELECT * FROM vista_pagos_pendientes LIMIT 10;
SELECT * FROM vista_resumen_carreras ORDER BY total_estudiantes DESC;

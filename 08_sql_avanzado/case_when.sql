-- CASE WHEN
SELECT nombre, apellido, promedio,
    CASE
        WHEN promedio >= 9 THEN 'Excelente'
        WHEN promedio >= 8 THEN 'Muy bueno'
        WHEN promedio >= 7 THEN 'Bueno'
        ELSE 'Revisar'
    END AS nivel_rendimiento
FROM estudiantes;

-- ============================================================================
-- CAMPUSPLAY SQL - CREACIÓN DE VISTAS
-- Archivo: 03_vistas.sql
-- ============================================================================
-- security_invoker = true hace que la vista use los permisos y políticas RLS
-- del usuario que la consulta, en lugar de los privilegios del creador.

CREATE OR REPLACE VIEW public.vista_estudiantes_activos
WITH (security_invoker = true) AS
SELECT
    e.id_estudiante,
    e.nombre,
    e.apellido,
    e.ciudad,
    e.promedio,
    c.nombre AS carrera
FROM public.estudiantes AS e
LEFT JOIN public.carreras AS c
       ON c.id_carrera = e.id_carrera
WHERE e.estado = 'Activo';

CREATE OR REPLACE VIEW public.vista_pagos_pendientes
WITH (security_invoker = true) AS
SELECT
    p.id_pago,
    e.nombre,
    e.apellido,
    p.concepto,
    p.monto,
    p.estado
FROM public.pagos AS p
INNER JOIN public.estudiantes AS e
        ON e.id_estudiante = p.id_estudiante
WHERE p.estado = 'Pendiente';

CREATE OR REPLACE VIEW public.vista_resumen_carreras
WITH (security_invoker = true) AS
SELECT
    c.id_carrera,
    c.nombre AS carrera,
    COUNT(e.id_estudiante) AS total_estudiantes,
    ROUND(AVG(e.promedio), 2) AS promedio_carrera
FROM public.carreras AS c
LEFT JOIN public.estudiantes AS e
       ON e.id_carrera = c.id_carrera
GROUP BY c.id_carrera, c.nombre;

SELECT *
FROM public.vista_estudiantes_activos
LIMIT 10;

SELECT *
FROM public.vista_pagos_pendientes
LIMIT 10;

SELECT *
FROM public.vista_resumen_carreras
ORDER BY total_estudiantes DESC, carrera;

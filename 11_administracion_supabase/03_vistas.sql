-- ============================================================================
-- CAMPUSPLAY SQL - CREACIÓN DE VISTAS
-- Archivo: 03_vistas.sql
--
-- OBJETIVO:
-- Aprender a guardar una consulta con un nombre reutilizable.
--
-- Una VIEW:
-- - se consulta como si fuera una tabla,
-- - normalmente no duplica los datos,
-- - facilita reportes y consultas frecuentes,
-- - puede ocultar columnas que no deben mostrarse.
-- ============================================================================


-- --------------------------------------------------------------------------
-- VISTA 1: ESTUDIANTES ACTIVOS
-- --------------------------------------------------------------------------

-- CREATE OR REPLACE permite crear la vista o reemplazar su definición.
CREATE OR REPLACE VIEW vista_estudiantes_activos AS
SELECT
    e.id_estudiante,
    e.nombre,
    e.apellido,
    e.ciudad,
    e.promedio,
    c.nombre AS carrera
FROM estudiantes AS e
LEFT JOIN carreras AS c
       ON c.id_carrera = e.id_carrera
WHERE e.estado = 'Activo';


-- --------------------------------------------------------------------------
-- VISTA 2: PAGOS PENDIENTES
-- --------------------------------------------------------------------------

CREATE OR REPLACE VIEW vista_pagos_pendientes AS
SELECT
    p.id_pago,
    e.nombre,
    e.apellido,
    p.concepto,
    p.monto,
    p.estado
FROM pagos AS p
INNER JOIN estudiantes AS e
        ON e.id_estudiante = p.id_estudiante
WHERE p.estado = 'Pendiente';


-- --------------------------------------------------------------------------
-- VISTA 3: RESUMEN POR CARRERA
-- --------------------------------------------------------------------------

-- Esta vista combina JOIN, COUNT, AVG y GROUP BY.
CREATE OR REPLACE VIEW vista_resumen_carreras AS
SELECT
    c.nombre AS carrera,
    COUNT(e.id_estudiante) AS total_estudiantes,
    ROUND(AVG(e.promedio), 2) AS promedio_carrera
FROM carreras AS c
LEFT JOIN estudiantes AS e
       ON e.id_carrera = c.id_carrera
GROUP BY
    c.id_carrera,
    c.nombre;


-- --------------------------------------------------------------------------
-- CONSULTAR LAS VISTAS
-- --------------------------------------------------------------------------

SELECT *
FROM vista_estudiantes_activos
LIMIT 10;

SELECT *
FROM vista_pagos_pendientes
LIMIT 10;

SELECT *
FROM vista_resumen_carreras
ORDER BY total_estudiantes DESC;


-- PARA EXPLICAR:
-- Las consultas originales siguen utilizando las tablas reales.
-- La vista únicamente guarda la definición del SELECT.

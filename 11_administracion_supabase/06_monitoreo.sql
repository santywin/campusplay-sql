-- ============================================================================
-- CAMPUSPLAY SQL - MONITOREO BÁSICO
-- Archivo: 06_monitoreo.sql
--
-- OBJETIVO:
-- Consultar estadísticas de actividad, tablas e índices de PostgreSQL.
--
-- IMPORTANTE:
-- Los resultados cambian según la actividad del proyecto.
-- Algunas vistas pueden mostrar pocas filas en proyectos pequeños.
-- ============================================================================


-- --------------------------------------------------------------------------
-- 1. ACTIVIDAD ACTUAL DE LA BASE DE DATOS
-- --------------------------------------------------------------------------

-- pg_stat_activity muestra conexiones y consultas activas.
SELECT
    pid,                       -- Identificador del proceso.
    usename,                   -- Usuario conectado.
    application_name,          -- Aplicación que abrió la conexión.
    state,                     -- Estado: active, idle, etc.
    query_start,               -- Momento en que inició la consulta.
    LEFT(query, 120) AS consulta
FROM pg_stat_activity
WHERE datname = CURRENT_DATABASE()
ORDER BY query_start DESC NULLS LAST;


-- --------------------------------------------------------------------------
-- 2. ESTADÍSTICAS POR TABLA
-- --------------------------------------------------------------------------

-- seq_scan: recorridos secuenciales.
-- idx_scan: búsquedas mediante índices.
-- n_tup_ins: filas insertadas.
-- n_tup_upd: filas actualizadas.
-- n_tup_del: filas eliminadas.
SELECT
    relname AS tabla,
    seq_scan,
    idx_scan,
    n_tup_ins AS insertados,
    n_tup_upd AS actualizados,
    n_tup_del AS eliminados
FROM pg_stat_user_tables
ORDER BY relname;


-- --------------------------------------------------------------------------
-- 3. USO DE ÍNDICES
-- --------------------------------------------------------------------------

SELECT
    relname AS tabla,
    indexrelname AS indice,
    idx_scan AS veces_utilizado
FROM pg_stat_user_indexes
ORDER BY idx_scan DESC, relname;


-- --------------------------------------------------------------------------
-- 4. COMPROBAR SI PG_STAT_STATEMENTS ESTÁ DISPONIBLE
-- --------------------------------------------------------------------------

-- Esta extensión reúne estadísticas de las consultas ejecutadas.
SELECT EXISTS (
    SELECT 1
    FROM pg_extension
    WHERE extname = 'pg_stat_statements'
) AS pg_stat_statements_disponible;


-- --------------------------------------------------------------------------
-- 5. CONSULTAS CON MAYOR TIEMPO ACUMULADO - OPCIONAL
-- --------------------------------------------------------------------------
--
-- Ejecute el siguiente bloque solamente si la consulta anterior devuelve TRUE.
-- En algunos proyectos la extensión puede no estar habilitada.
--
-- SELECT
--     calls,
--     ROUND(total_exec_time::numeric, 2) AS tiempo_total_ms,
--     ROUND(mean_exec_time::numeric, 2) AS promedio_ms,
--     LEFT(query, 150) AS consulta
-- FROM pg_stat_statements
-- WHERE dbid = (
--     SELECT oid
--     FROM pg_database
--     WHERE datname = CURRENT_DATABASE()
-- )
-- ORDER BY total_exec_time DESC
-- LIMIT 10;


-- PREGUNTA PARA LA CLASE:
-- ¿Cuál es la diferencia entre monitorear una base de datos y respaldarla?

-- ============================================================================
-- CAMPUSPLAY SQL - MONITOREO BÁSICO
-- Archivo: 06_monitoreo.sql
-- ============================================================================

-- 1. Actividad actual de la base.
SELECT
    pid,
    usename,
    application_name,
    state,
    query_start,
    LEFT(query, 120) AS consulta
FROM pg_catalog.pg_stat_activity
WHERE datname = CURRENT_DATABASE()
ORDER BY query_start DESC NULLS LAST;

-- 2. Estadísticas por tabla.
SELECT
    schemaname,
    relname AS tabla,
    seq_scan,
    idx_scan,
    n_tup_ins AS insertados,
    n_tup_upd AS actualizados,
    n_tup_del AS eliminados
FROM pg_catalog.pg_stat_user_tables
WHERE schemaname = 'public'
ORDER BY relname;

-- 3. Uso de índices.
SELECT
    schemaname,
    relname AS tabla,
    indexrelname AS indice,
    idx_scan AS veces_utilizado
FROM pg_catalog.pg_stat_user_indexes
WHERE schemaname = 'public'
ORDER BY idx_scan DESC, relname, indexrelname;

-- 4. Comprobar pg_stat_statements.
SELECT EXISTS (
    SELECT 1
    FROM pg_catalog.pg_extension
    WHERE extname = 'pg_stat_statements'
) AS pg_stat_statements_disponible;

-- Consulta opcional si la extensión está disponible:
-- SELECT
--     calls,
--     ROUND(total_exec_time::numeric, 2) AS tiempo_total_ms,
--     ROUND(mean_exec_time::numeric, 2) AS promedio_ms,
--     LEFT(query, 150) AS consulta
-- FROM extensions.pg_stat_statements
-- ORDER BY total_exec_time DESC
-- LIMIT 10;

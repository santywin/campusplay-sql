-- 1. Actividad actual de la base de datos.
SELECT
    pid,
    usename,
    application_name,
    state,
    query_start,
    LEFT(query, 120) AS consulta
FROM pg_stat_activity
WHERE datname = CURRENT_DATABASE()
ORDER BY query_start DESC NULLS LAST;

-- 2. Estadísticas de lectura y modificación por tabla.
SELECT
    relname AS tabla,
    seq_scan,
    idx_scan,
    n_tup_ins AS insertados,
    n_tup_upd AS actualizados,
    n_tup_del AS eliminados
FROM pg_stat_user_tables
ORDER BY relname;

-- 3. Uso de índices.
SELECT
    relname AS tabla,
    indexrelname AS indice,
    idx_scan AS veces_utilizado
FROM pg_stat_user_indexes
ORDER BY idx_scan DESC, relname;

-- 4. Consultas con mayor tiempo acumulado.
-- pg_stat_statements está disponible normalmente en proyectos Supabase.
SELECT
    calls,
    ROUND(total_exec_time::numeric, 2) AS tiempo_total_ms,
    ROUND(mean_exec_time::numeric, 2) AS promedio_ms,
    LEFT(query, 150) AS consulta
FROM pg_stat_statements
WHERE dbid = (SELECT oid FROM pg_database WHERE datname = CURRENT_DATABASE())
ORDER BY total_exec_time DESC
LIMIT 10;



SELECT version();



SELECT
    current_database() AS database_name,
    pg_size_pretty(
        pg_database_size(current_database())
    ) AS database_size;



SELECT
    pid,
    usename,
    application_name,
    client_addr,
    state,
    query
FROM pg_stat_activity
WHERE datname = current_database();



SELECT
    datname,
    numbackends,
    xact_commit,
    xact_rollback,
    blks_read,
    blks_hit,
    tup_returned,
    tup_fetched,
    tup_inserted,
    tup_updated,
    tup_deleted
FROM pg_stat_database
WHERE datname = current_database();



SELECT
    datname,
    ROUND(
        100.0 * blks_hit /
        NULLIF(blks_hit + blks_read, 0),
        2
    ) AS cache_hit_ratio_percent
FROM pg_stat_database
WHERE datname = current_database();



SELECT
    name,
    default_version,
    installed_version
FROM pg_available_extensions
WHERE name = 'pg_stat_statements';


SELECT
    query,
    calls,
    total_exec_time,
    mean_exec_time,
    rows
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 10;



SHOW logging_collector;
SHOW log_destination;
SHOW log_min_duration_statement;
SHOW log_rotation_age;
SHOW log_rotation_size;



SELECT
    state,
    COUNT(*) AS connection_count
FROM pg_stat_activity
WHERE datname = current_database()
GROUP BY state
ORDER BY connection_count DESC;



SELECT
    datname,
    xact_commit,
    xact_rollback,
    conflicts,
    deadlocks
FROM pg_stat_database
WHERE datname = current_database();




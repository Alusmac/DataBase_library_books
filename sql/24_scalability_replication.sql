

SELECT version();




SELECT
    current_database() AS database_name,
    pg_size_pretty(
        pg_database_size(current_database())
    ) AS database_size;




SELECT
    COUNT(*) AS total_connections,
    COUNT(*) FILTER (
        WHERE state = 'active'
    ) AS active_connections,
    COUNT(*) FILTER (
        WHERE state = 'idle'
    ) AS idle_connections
FROM pg_stat_activity
WHERE datname = current_database();




SHOW wal_level;
SHOW max_wal_senders;
SHOW max_replication_slots;
SHOW synchronous_commit;




SELECT
    application_name,
    client_addr,
    state,
    sync_state,
    sent_lsn,
    write_lsn,
    flush_lsn,
    replay_lsn
FROM pg_stat_replication;




SELECT
    application_name,
    state,
    pg_size_pretty(
        pg_wal_lsn_diff(sent_lsn, replay_lsn)::BIGINT
    ) AS replication_lag_bytes
FROM pg_stat_replication;




SELECT
    slot_name,
    slot_type,
    active,
    restart_lsn
FROM pg_replication_slots;




SELECT
    pg_current_wal_lsn() AS current_wal_position;




SELECT
    wal_records,
    wal_fpi,
    wal_bytes,
    wal_buffers_full
FROM pg_stat_wal;




SELECT
    pg_is_in_recovery() AS is_standby_server;







SELECT
    current_database() AS database_name,
    CURRENT_TIMESTAMP AS check_time,
    'Database is available' AS status;




SELECT
    schemaname,
    relname AS table_name,
    n_live_tup AS estimated_rows
FROM pg_stat_user_tables
ORDER BY relname;



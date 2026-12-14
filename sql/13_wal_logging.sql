SHOW wal_level;

SHOW archive_mode;

SHOW synchronous_commit;

SHOW checkpoint_timeout;

SHOW max_wal_size;

SHOW min_wal_size;



SELECT pg_current_wal_lsn() AS current_wal_lsn;



SELECT pg_walfile_name(
               pg_current_wal_lsn()
       ) AS current_wal_file;



SELECT
    wal_records,
    wal_fpi,
    wal_bytes,
    wal_buffers_full,
    stats_reset
FROM pg_stat_wal;



SELECT pg_current_wal_lsn() AS lsn_before;


BEGIN;

UPDATE readers
SET phone = '+490000000000'
WHERE reader_id = 1;



SELECT reader_id,
       first_name,
       last_name,
       phone
FROM readers
WHERE reader_id = 1;



SELECT pg_current_wal_lsn() AS lsn_during;



ROLLBACK;



SELECT reader_id,
       first_name,
       last_name,
       phone
FROM readers
WHERE reader_id = 1;



SELECT pg_current_wal_lsn() AS lsn_after;



SELECT pg_size_pretty(
               pg_wal_lsn_diff(
                       pg_current_wal_lsn(),
                       '0/0'
               )::BIGINT
       ) AS total_wal_position_bytes;



SELECT num_timed,
       num_requested,
       write_time,
       sync_time,
       buffers_written,
       stats_reset
FROM pg_stat_checkpointer;



SELECT pg_size_pretty(
               pg_database_size(current_database())
       ) AS database_size;



SELECT current_database() AS database_name,
       current_user       AS connected_user,
       version()          AS postgresql_version;





SHOW wal_level;
SHOW archive_mode;
SHOW archive_command;
SHOW fsync;
SHOW synchronous_commit;
SHOW full_page_writes;


SELECT
    pg_current_wal_lsn() AS current_wal_lsn,
    pg_walfile_name(pg_current_wal_lsn()) AS current_wal_file;



SELECT
    wal_records,
    wal_fpi,
    wal_bytes,
    wal_buffers_full
FROM pg_stat_wal;



CREATE TABLE IF NOT EXISTS durability_test (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    message TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



BEGIN;

INSERT INTO durability_test (message)
VALUES ('Committed transaction - data must survive crash');

COMMIT;



SELECT *
FROM durability_test;



BEGIN;

INSERT INTO durability_test (message)
VALUES ('Uncommitted transaction - should be rolled back');



ROLLBACK;



SELECT *
FROM durability_test;



SELECT
    pg_current_wal_lsn() AS current_wal_lsn,
    pg_walfile_name(pg_current_wal_lsn()) AS current_wal_file;



SELECT
    pg_size_pretty(pg_database_size(current_database()))
    AS database_size;



SELECT version();






SHOW wal_level;
SHOW max_wal_senders;
SHOW max_replication_slots;




SELECT
    pg_current_wal_lsn() AS current_wal_position;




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
    status,
    receive_start_lsn,
    written_lsn,
    flushed_lsn,
    latest_end_lsn,
    sender_host
FROM pg_stat_wal_receiver;




SELECT
    table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_name IN ('books', 'readers', 'loans')
ORDER BY table_name;




SELECT current_setting('wal_level') AS wal_level;




DO $$
BEGIN
    IF current_setting('wal_level') = 'logical'
       AND to_regclass('public.books') IS NOT NULL
       AND to_regclass('public.readers') IS NOT NULL
       AND to_regclass('public.loans') IS NOT NULL
    THEN
        IF NOT EXISTS (
            SELECT 1
            FROM pg_publication
            WHERE pubname = 'library_publication'
        )
        THEN
            CREATE PUBLICATION library_publication
            FOR TABLE public.books,
                     public.readers,
                     public.loans;
        END IF;

        RAISE NOTICE 'Logical publication is ready.';
    ELSE
        RAISE NOTICE
        'Publication not created. Check wal_level and required tables.';
    END IF;
END
$$;




SELECT
    pubname,
    puballtables,
    pubinsert,
    pubupdate,
    pubdelete
FROM pg_publication;




SELECT
    pubname,
    schemaname,
    tablename
FROM pg_publication_tables
WHERE pubname = 'library_publication'
ORDER BY tablename;




SELECT
    subname,
    subenabled,
    subslotname
FROM pg_subscription;





SELECT
    slot_name,
    slot_type,
    database,
    active
FROM pg_replication_slots;





SELECT current_database() AS database_name,
       version() AS postgresql_version;




SELECT pg_size_pretty(
    pg_database_size(current_database())
) AS database_size;




SELECT table_schema,
       table_name
FROM information_schema.tables
WHERE table_schema NOT IN ('pg_catalog', 'information_schema')
  AND table_type = 'BASE TABLE'
ORDER BY table_schema, table_name;




SELECT
    (SELECT COUNT(*) FROM books) AS total_books,
    (SELECT COUNT(*) FROM readers) AS total_readers,
    (SELECT COUNT(*) FROM loans) AS total_loans;



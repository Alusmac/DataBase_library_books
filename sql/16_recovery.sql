SELECT current_database() AS database_name,
       version()          AS postgresql_version;



SELECT pg_size_pretty(
               pg_database_size(current_database())
       ) AS database_size;



SELECT table_schema,
       table_name
FROM information_schema.tables
WHERE table_schema NOT IN ('pg_catalog', 'information_schema')
  AND table_type = 'BASE TABLE'
ORDER BY table_schema, table_name;



CREATE TEMP TABLE recovery_test
(
    id          SERIAL PRIMARY KEY,
    description VARCHAR(100)
);

INSERT INTO recovery_test (description)
VALUES ('First record'),
       ('Second record'),
       ('Third record');



SELECT *
FROM recovery_test;



DELETE
FROM recovery_test
WHERE id = 2;



SELECT *
FROM recovery_test;



INSERT INTO recovery_test (id, description)
    OVERRIDING SYSTEM VALUE
VALUES (2, 'Second record');



SELECT *
FROM recovery_test;



BEGIN;

INSERT INTO recovery_test (description)
VALUES ('Temporary record');



ROLLBACK;



SELECT *
FROM recovery_test;



SELECT COUNT(*) AS recovered_records
FROM recovery_test;


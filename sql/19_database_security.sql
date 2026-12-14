


DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'db_admin') THEN
        CREATE ROLE db_admin LOGIN PASSWORD 'AdminPass2026!';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'librarian') THEN
        CREATE ROLE librarian LOGIN PASSWORD 'LibrarianPass2026!';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'operator') THEN
        CREATE ROLE operator LOGIN PASSWORD 'OperatorPass2026!';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'readonly') THEN
        CREATE ROLE readonly LOGIN PASSWORD 'ReadOnlyPass2026!';
    END IF;
END
$$;




GRANT CONNECT ON DATABASE library_db TO db_admin;
GRANT CONNECT ON DATABASE library_db TO librarian;
GRANT CONNECT ON DATABASE library_db TO operator;
GRANT CONNECT ON DATABASE library_db TO readonly;




GRANT ALL PRIVILEGES ON SCHEMA public TO db_admin;

GRANT USAGE ON SCHEMA public TO librarian;
GRANT USAGE ON SCHEMA public TO operator;
GRANT USAGE ON SCHEMA public TO readonly;




GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO db_admin;



GRANT SELECT, INSERT, UPDATE
ON books, authors, book_authors, publishers, readers, copies
TO librarian;

GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO librarian;




GRANT SELECT
ON books, authors, readers, copies, loans, fines
TO operator;

GRANT INSERT, UPDATE
ON loans, copies, fines
TO operator;

GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO operator;




GRANT SELECT
ON ALL TABLES IN SCHEMA public
TO readonly;




ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT SELECT ON TABLES TO readonly;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT ALL PRIVILEGES ON TABLES TO db_admin;




CREATE EXTENSION IF NOT EXISTS pgcrypto;


SELECT crypt('ExamplePassword2026', gen_salt('bf')) AS password_hash;



SELECT
    rolname,
    rolsuper,
    rolcreaterole,
    rolcreatedb,
    rolcanlogin
FROM pg_roles
WHERE rolname IN (
    'db_admin',
    'librarian',
    'operator',
    'readonly'
)
ORDER BY rolname;




SELECT
    grantee,
    table_name,
    privilege_type
FROM information_schema.role_table_grants
WHERE grantee IN (
    'db_admin',
    'librarian',
    'operator',
    'readonly'
)
ORDER BY grantee, table_name, privilege_type;

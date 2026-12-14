CREATE INDEX IF NOT EXISTS idx_books_publication_year
    ON books (publication_year);



CREATE INDEX IF NOT EXISTS idx_copies_status
    ON copies (status);



CREATE INDEX IF NOT EXISTS idx_loans_reader_id
    ON loans (reader_id);



CREATE INDEX IF NOT EXISTS idx_loans_reader_date
    ON loans (reader_id, loan_date);



CREATE INDEX IF NOT EXISTS idx_loans_active
    ON loans (reader_id, due_date)
    WHERE return_date IS NULL;



CREATE INDEX IF NOT EXISTS idx_authors_last_name
    ON authors (last_name);



CREATE UNIQUE INDEX IF NOT EXISTS idx_readers_email_lower
    ON readers (LOWER(email))
    WHERE email IS NOT NULL;



SELECT tablename,
       indexname,
       indexdef
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;



EXPLAIN
SELECT *
FROM books
WHERE publication_year = 1997;



EXPLAIN
SELECT *
FROM copies
WHERE status = 'available';



EXPLAIN
SELECT *
FROM loans
WHERE reader_id = 1
  AND return_date IS NULL;



EXPLAIN ANALYZE
SELECT *
FROM books
WHERE publication_year = 1997;



EXPLAIN ANALYZE
SELECT *
FROM loans
WHERE reader_id = 1
  AND return_date IS NULL;



EXPLAIN ANALYZE
SELECT *
FROM authors
WHERE last_name = 'Orwell';



EXPLAIN (ANALYZE, BUFFERS)
SELECT l.loan_id,
       l.reader_id,
       l.due_date
FROM loans l
WHERE l.reader_id = 1
  AND l.return_date IS NULL;



ANALYZE books;
ANALYZE copies;
ANALYZE loans;
ANALYZE authors;
ANALYZE readers;



SELECT tablename,
       indexname,
       pg_size_pretty(
               pg_relation_size(indexname::regclass)
       ) AS index_size
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;




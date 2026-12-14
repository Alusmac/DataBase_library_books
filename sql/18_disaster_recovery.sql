



SELECT COUNT(*) AS books_before_deletion
FROM books;


DROP TABLE IF EXISTS books CASCADE;


SELECT to_regclass('public.books') AS deleted_table;






CREATE TABLE IF NOT EXISTS import_test (
    id INTEGER PRIMARY KEY,
    book_title VARCHAR(100) NOT NULL
);


TRUNCATE TABLE import_test;


INSERT INTO import_test (id, book_title)
VALUES (1, 'Clean Code');


BEGIN;


INSERT INTO import_test (id, book_title)
VALUES (1, 'Incorrect imported record');


ROLLBACK;


SELECT *
FROM import_test;


DROP TABLE IF EXISTS import_test;






SELECT 'publishers' AS table_name, COUNT(*) AS total
FROM publishers

UNION ALL

SELECT 'books', COUNT(*)
FROM books

UNION ALL

SELECT 'authors', COUNT(*)
FROM authors

UNION ALL

SELECT 'readers', COUNT(*)
FROM readers

UNION ALL

SELECT 'copies', COUNT(*)
FROM copies

UNION ALL

SELECT 'loans', COUNT(*)
FROM loans

UNION ALL

SELECT 'fines', COUNT(*)
FROM fines;




SELECT COUNT(*) AS invalid_reader_references
FROM loans l
LEFT JOIN readers r
    ON l.reader_id = r.reader_id
WHERE r.reader_id IS NULL;



SELECT COUNT(*) AS invalid_copy_references
FROM loans l
LEFT JOIN copies c
    ON l.copy_id = c.copy_id
WHERE c.copy_id IS NULL;




SELECT COUNT(*) AS invalid_book_references
FROM copies c
LEFT JOIN books b
    ON c.book_id = b.book_id
WHERE b.book_id IS NULL;




SELECT
    COUNT(*) AS total_fines,
    COALESCE(SUM(amount), 0) AS total_fine_amount
FROM fines;




SELECT COUNT(*) AS active_loans
FROM loans
WHERE return_date IS NULL;




SELECT
    c.copy_id,
    c.status,
    l.return_date
FROM copies c
JOIN loans l
    ON c.copy_id = l.copy_id
WHERE
    (l.return_date IS NULL AND c.status <> 'borrowed')
    OR
    (l.return_date IS NOT NULL AND c.status = 'borrowed');




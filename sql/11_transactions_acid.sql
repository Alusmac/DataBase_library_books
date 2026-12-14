BEGIN;

UPDATE readers
SET phone = '+380000000001'
WHERE reader_id = 1;


SELECT *
FROM readers
WHERE reader_id = 1;


COMMIT;



BEGIN;

UPDATE readers
SET phone = '+380000000002'
WHERE reader_id = 1;

SELECT *
FROM readers
WHERE reader_id = 1;


ROLLBACK;


SELECT *
FROM readers
WHERE reader_id = 1;



BEGIN;

UPDATE readers
SET phone = '+380000000003'
WHERE reader_id = 1;

SAVEPOINT first_change;

UPDATE readers
SET phone = '+380000000004'
WHERE reader_id = 1;

SELECT *
FROM readers
WHERE reader_id = 1;


ROLLBACK TO SAVEPOINT first_change;

SELECT *
FROM readers
WHERE reader_id = 1;


ROLLBACK;



BEGIN;


SELECT copy_id, status
FROM copies
WHERE copy_id = 1
    FOR UPDATE;


UPDATE copies
SET status = 'borrowed'
WHERE copy_id = 1
  AND status = 'available';


SELECT *
FROM copies
WHERE copy_id = 1;


ROLLBACK;



BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;

SELECT *
FROM books;

COMMIT;



BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;

SELECT *
FROM books;

COMMIT;



BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;

SELECT *
FROM books;

COMMIT;



BEGIN;

SELECT *
FROM copies
WHERE copy_id = 1
    FOR UPDATE;



ROLLBACK;



BEGIN;

SELECT *
FROM books
WHERE book_id = 1
    FOR SHARE;

ROLLBACK;



SHOW transaction_isolation;



SHOW transaction_isolation;




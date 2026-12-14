CREATE OR REPLACE VIEW book_details AS
SELECT b.book_id,
       b.title,
       b.isbn,
       b.publication_year,
       a.first_name || ' ' || a.last_name AS author_name,
       p.name                             AS publisher_name
FROM books b
         LEFT JOIN book_authors ba
                   ON b.book_id = ba.book_id
         LEFT JOIN authors a
                   ON ba.author_id = a.author_id
         LEFT JOIN publishers p
                   ON b.publisher_id = p.publisher_id;



CREATE OR REPLACE VIEW reader_loans AS
SELECT r.reader_id,
       r.first_name,
       r.last_name,
       r.email,
       l.loan_id,
       l.loan_date,
       l.due_date,
       l.return_date
FROM readers r
         LEFT JOIN loans l
                   ON r.reader_id = l.reader_id;



CREATE OR REPLACE VIEW available_books AS
SELECT c.copy_id,
       c.inventory_number,
       b.book_id,
       b.title,
       c.status
FROM copies c
         INNER JOIN books b
                    ON c.book_id = b.book_id
WHERE c.status = 'available';



CREATE OR REPLACE VIEW active_loans AS
SELECT l.loan_id,
       r.reader_id,
       r.first_name,
       r.last_name,
       b.title,
       c.inventory_number,
       l.loan_date,
       l.due_date
FROM loans l
         INNER JOIN readers r
                    ON l.reader_id = r.reader_id
         INNER JOIN copies c
                    ON l.copy_id = c.copy_id
         INNER JOIN books b
                    ON c.book_id = b.book_id
WHERE l.return_date IS NULL;



CREATE OR REPLACE VIEW unpaid_fines AS
SELECT f.fine_id,
       f.loan_id,
       r.first_name,
       r.last_name,
       b.title,
       f.amount,
       f.reason,
       f.fine_date
FROM fines f
         INNER JOIN loans l
                    ON f.loan_id = l.loan_id
         INNER JOIN readers r
                    ON l.reader_id = r.reader_id
         INNER JOIN copies c
                    ON l.copy_id = c.copy_id
         INNER JOIN books b
                    ON c.book_id = b.book_id
WHERE f.payment_status = 'unpaid';



CREATE OR REPLACE VIEW author_book_counts AS
SELECT a.author_id,
       a.first_name,
       a.last_name,
       COUNT(ba.book_id) AS books_count
FROM authors a
         LEFT JOIN book_authors ba
                   ON a.author_id = ba.author_id
GROUP BY a.author_id,
         a.first_name,
         a.last_name;



CREATE OR REPLACE VIEW publisher_book_counts AS
SELECT p.publisher_id,
       p.name           AS publisher_name,
       COUNT(b.book_id) AS books_count
FROM publishers p
         LEFT JOIN books b
                   ON p.publisher_id = b.publisher_id
GROUP BY p.publisher_id,
         p.name;



SELECT *
FROM book_details;


SELECT *
FROM reader_loans;


SELECT *
FROM available_books;


SELECT *
FROM active_loans;


SELECT *
FROM unpaid_fines;


SELECT *
FROM author_book_counts
ORDER BY books_count DESC;


SELECT *
FROM publisher_book_counts
ORDER BY books_count DESC;


SELECT *
FROM book_details
WHERE publication_year > 1900;


SELECT *
FROM active_loans
WHERE first_name = 'Anna';


SELECT *
FROM unpaid_fines
WHERE amount > 10;




SELECT b.title,
       p.name AS publisher_name
FROM books b
         INNER JOIN publishers p
                    ON b.publisher_id = p.publisher_id;



SELECT b.title,
       a.first_name,
       a.last_name
FROM books b
         INNER JOIN book_authors ba
                    ON b.book_id = ba.book_id
         INNER JOIN authors a
                    ON ba.author_id = a.author_id;



SELECT l.loan_id,
       r.first_name,
       r.last_name,
       l.loan_date,
       l.due_date
FROM loans l
         INNER JOIN readers r
                    ON l.reader_id = r.reader_id;



SELECT b.title,
       p.name AS publisher_name
FROM books b
         LEFT JOIN publishers p
                   ON b.publisher_id = p.publisher_id;



SELECT a.first_name,
       a.last_name,
       b.title AS book_title
FROM authors a
         LEFT JOIN book_authors ba
                   ON a.author_id = ba.author_id
         LEFT JOIN books b
                   ON ba.book_id = b.book_id;



SELECT r.first_name,
       r.last_name,
       l.loan_id,
       l.loan_date
FROM readers r
         LEFT JOIN loans l
                   ON r.reader_id = l.reader_id;



SELECT b.title,
       p.name AS publisher_name
FROM books b
         RIGHT JOIN publishers p
                    ON b.publisher_id = p.publisher_id;



SELECT a.first_name,
       a.last_name,
       ba.book_id
FROM book_authors ba
         RIGHT JOIN authors a
                    ON ba.author_id = a.author_id;



SELECT b.title,
       p.name AS publisher_name
FROM books b
         FULL OUTER JOIN publishers p
                         ON b.publisher_id = p.publisher_id;



SELECT r.first_name,
       r.last_name,
       l.loan_id
FROM readers r
         FULL OUTER JOIN loans l
                         ON r.reader_id = l.reader_id;



SELECT b.title,
       a.first_name,
       a.last_name,
       p.name AS publisher_name
FROM books b
         INNER JOIN book_authors ba
                    ON b.book_id = ba.book_id
         INNER JOIN authors a
                    ON ba.author_id = a.author_id
         LEFT JOIN publishers p
                   ON b.publisher_id = p.publisher_id;



SELECT l.loan_id,
       r.first_name,
       r.last_name,
       b.title,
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



SELECT l.loan_id,
       r.first_name || ' ' || r.last_name AS reader_name,
       s.first_name || ' ' || s.last_name AS staff_name,
       l.loan_date
FROM loans l
         INNER JOIN readers r
                    ON l.reader_id = r.reader_id
         INNER JOIN staff s
                    ON l.staff_id = s.staff_id;



SELECT b.title,
       p.name AS publisher_name
FROM books b
         INNER JOIN publishers p
                    ON b.publisher_id = p.publisher_id
WHERE p.name = 'Penguin Books';



SELECT r.first_name,
       r.last_name,
       b.title,
       l.due_date
FROM loans l
         INNER JOIN readers r
                    ON l.reader_id = r.reader_id
         INNER JOIN copies c
                    ON l.copy_id = c.copy_id
         INNER JOIN books b
                    ON c.book_id = b.book_id
WHERE l.return_date IS NULL
  AND r.email = 'anna.smith@example.com';



SELECT a.first_name,
       a.last_name,
       COUNT(ba.book_id) AS books_count
FROM authors a
         LEFT JOIN book_authors ba
                   ON a.author_id = ba.author_id
GROUP BY a.author_id, a.first_name, a.last_name
ORDER BY books_count DESC;



SELECT p.name           AS publisher_name,
       COUNT(b.book_id) AS books_count
FROM publishers p
         LEFT JOIN books b
                   ON p.publisher_id = b.publisher_id
GROUP BY p.publisher_id, p.name
ORDER BY books_count DESC;



SELECT r.first_name,
       r.last_name,
       COUNT(l.loan_id) AS loans_count
FROM readers r
         LEFT JOIN loans l
                   ON r.reader_id = l.reader_id
GROUP BY r.reader_id, r.first_name, r.last_name
ORDER BY loans_count DESC;



SELECT a.first_name,
       a.last_name,
       COUNT(ba.book_id) AS books_count
FROM authors a
         INNER JOIN book_authors ba
                    ON a.author_id = ba.author_id
GROUP BY a.author_id, a.first_name, a.last_name
HAVING COUNT(ba.book_id) > 1;



SELECT r.first_name,
       r.last_name,
       COUNT(l.loan_id) AS loans_count
FROM readers r
         INNER JOIN loans l
                    ON r.reader_id = l.reader_id
GROUP BY r.reader_id, r.first_name, r.last_name
HAVING COUNT(l.loan_id) > 1;


SELECT f.fine_id,
       r.first_name,
       r.last_name,
       b.title,
       f.amount,
       f.payment_status
FROM fines f
         INNER JOIN loans l
                    ON f.loan_id = l.loan_id
         INNER JOIN readers r
                    ON l.reader_id = r.reader_id
         INNER JOIN copies c
                    ON l.copy_id = c.copy_id
         INNER JOIN books b
                    ON c.book_id = b.book_id;



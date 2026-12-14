SELECT title
FROM books
WHERE publisher_id = (SELECT publisher_id
                      FROM publishers
                      WHERE name = 'Penguin Books');



SELECT title, publication_year
FROM books
WHERE publication_year > (SELECT AVG(publication_year)
                          FROM books);



SELECT *
FROM fines
WHERE amount = (SELECT MAX(amount)
                FROM fines);



SELECT title
FROM books
WHERE book_id IN (SELECT ba.book_id
                  FROM book_authors ba
                           INNER JOIN authors a
                                      ON ba.author_id = a.author_id
                  WHERE a.first_name = 'George'
                    AND a.last_name = 'Orwell');



SELECT first_name, last_name
FROM readers
WHERE reader_id IN (SELECT reader_id
                    FROM loans);



SELECT title
FROM books
WHERE book_id IN (SELECT book_id
                  FROM copies
                  WHERE status = 'borrowed');


SELECT first_name, last_name
FROM readers
WHERE reader_id NOT IN (SELECT reader_id
                        FROM loans);



SELECT title
FROM books
WHERE book_id NOT IN (SELECT book_id
                      FROM copies
                      WHERE status = 'borrowed');



SELECT r.reader_id,
       r.first_name,
       r.last_name
FROM readers r
WHERE EXISTS (SELECT 1
              FROM loans l
              WHERE l.reader_id = r.reader_id);



SELECT a.author_id,
       a.first_name,
       a.last_name
FROM authors a
WHERE EXISTS (SELECT 1
              FROM book_authors ba
              WHERE ba.author_id = a.author_id);



SELECT b.book_id,
       b.title
FROM books b
WHERE EXISTS (SELECT 1
              FROM copies c
              WHERE c.book_id = b.book_id);



SELECT r.reader_id,
       r.first_name,
       r.last_name
FROM readers r
WHERE NOT EXISTS (SELECT 1
                  FROM loans l
                  WHERE l.reader_id = r.reader_id);



SELECT a.author_id,
       a.first_name,
       a.last_name
FROM authors a
WHERE NOT EXISTS (SELECT 1
                  FROM book_authors ba
                  WHERE ba.author_id = a.author_id);



SELECT b.book_id,
       b.title
FROM books b
WHERE NOT EXISTS (SELECT 1
                  FROM copies c
                  WHERE c.book_id = b.book_id);



SELECT b.title,
       b.publication_year,
       b.publisher_id
FROM books b
WHERE b.publication_year > (SELECT AVG(b2.publication_year)
                            FROM books b2
                            WHERE b2.publisher_id = b.publisher_id);



SELECT r.reader_id,
       r.first_name,
       r.last_name,
       (SELECT COUNT(*)
        FROM loans l
        WHERE l.reader_id = r.reader_id) AS loans_count
FROM readers r;


SELECT r.reader_id,
       r.first_name,
       r.last_name
FROM readers r
WHERE EXISTS (SELECT 1
              FROM loans l
              WHERE l.reader_id = r.reader_id
                AND l.loan_date = (SELECT MAX(l2.loan_date)
                                   FROM loans l2
                                   WHERE l2.reader_id = r.reader_id));



SELECT publisher_stats.publisher_id,
       publisher_stats.books_count
FROM (SELECT publisher_id,
             COUNT(*) AS books_count
      FROM books
      GROUP BY publisher_id) AS publisher_stats
WHERE publisher_stats.books_count > 1;


SELECT fine_stats.payment_status,
       fine_stats.average_amount
FROM (SELECT payment_status,
             AVG(amount) AS average_amount
      FROM fines
      GROUP BY payment_status) AS fine_stats;



SELECT fine_id,
       amount,
       payment_status
FROM fines
WHERE amount > (SELECT AVG(amount)
                FROM fines);


SELECT title,
       publication_year
FROM books
WHERE publication_year = (SELECT MAX(publication_year)
                          FROM books);



SELECT first_name,
       last_name
FROM readers
WHERE reader_id IN (SELECT l.reader_id
                    FROM loans l
                             INNER JOIN fines f
                                        ON l.loan_id = f.loan_id
                    WHERE f.payment_status = 'unpaid');



SELECT b.book_id,
       b.title
FROM books b
WHERE NOT EXISTS (SELECT 1
                  FROM copies c
                           INNER JOIN loans l
                                      ON c.copy_id = l.copy_id
                  WHERE c.book_id = b.book_id);


SELECT r.first_name,
       r.last_name
FROM readers r
WHERE EXISTS (SELECT 1
              FROM loans l
                       INNER JOIN copies c
                                  ON l.copy_id = c.copy_id
                       INNER JOIN books b
                                  ON c.book_id = b.book_id
              WHERE l.reader_id = r.reader_id
                AND b.publication_year < 1950);




SELECT *
FROM books;


SELECT title, publication_year, isbn
FROM books;


SELECT *
FROM readers;


SELECT first_name, last_name, country
FROM authors;



SELECT title, publication_year
FROM books
WHERE publication_year < 1950;


SELECT title, publication_year
FROM books
WHERE publication_year > 2000;


SELECT *
FROM copies
WHERE status = 'available';


SELECT *
FROM copies
WHERE status = 'borrowed';


SELECT first_name, last_name, email
FROM readers
WHERE email LIKE '%@gmail.com';



SELECT title, publication_year
FROM books
WHERE publication_year > 1900
  AND publication_year < 2000;


SELECT title, publication_year
FROM books
WHERE publication_year < 1900
   OR publication_year > 2000;


SELECT *
FROM copies
WHERE NOT status = 'available';




SELECT title
FROM books
ORDER BY title ASC;


SELECT title, publication_year
FROM books
ORDER BY publication_year DESC;


SELECT first_name, last_name
FROM readers
ORDER BY last_name ASC;



SELECT DISTINCT country
FROM authors
WHERE country IS NOT NULL;


SELECT DISTINCT status
FROM copies;



SELECT *
FROM books
LIMIT 5;


SELECT title, publication_year
FROM books
ORDER BY publication_year DESC
LIMIT 3;


SELECT *
FROM books
WHERE title LIKE 'The%';


SELECT *
FROM books
WHERE title ILIKE '%harry%';


SELECT *
FROM authors
WHERE last_name LIKE 'S%';





SELECT title, publication_year
FROM books
WHERE publication_year BETWEEN 1900 AND 2000;


SELECT *
FROM fines
WHERE amount BETWEEN 5 AND 20;



SELECT *
FROM copies
WHERE status IN ('available', 'borrowed');


SELECT title, publication_year
FROM books
WHERE publication_year IN (1813, 1949, 1997);



SELECT *
FROM loans
WHERE return_date IS NULL;


SELECT *
FROM loans
WHERE return_date IS NOT NULL;


SELECT *
FROM books
WHERE isbn IS NULL;



SELECT COUNT(*) AS total_books
FROM books;


SELECT COUNT(*) AS total_readers
FROM readers;


SELECT AVG(publication_year) AS average_publication_year
FROM books;


SELECT MIN(publication_year) AS earliest_year
FROM books;


SELECT MAX(publication_year) AS latest_year
FROM books;


SELECT SUM(amount) AS total_fines
FROM fines;





SELECT publisher_id, COUNT(*) AS books_count
FROM books
GROUP BY publisher_id;


SELECT status, COUNT(*) AS copies_count
FROM copies
GROUP BY status;


SELECT registration_date, COUNT(*) AS readers_count
FROM readers
GROUP BY registration_date
ORDER BY registration_date;



SELECT publisher_id, COUNT(*) AS books_count
FROM books
GROUP BY publisher_id
HAVING COUNT(*) > 1;


SELECT status, COUNT(*) AS copies_count
FROM copies
GROUP BY status
HAVING COUNT(*) >= 2;



SELECT publisher_id, COUNT(*) AS books_count
FROM books
WHERE publication_year > 1900
GROUP BY publisher_id
HAVING COUNT(*) >= 1
ORDER BY books_count DESC;


SELECT SUM(amount) AS unpaid_fines
FROM fines
WHERE payment_status = 'unpaid';




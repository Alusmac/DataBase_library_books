SELECT table_name,
       column_name,
       data_type,
       is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
ORDER BY table_name, ordinal_position;



SELECT tc.constraint_name,
       kcu.column_name,
       kcu.ordinal_position
FROM information_schema.table_constraints AS tc
         JOIN information_schema.key_column_usage AS kcu
              ON tc.constraint_name = kcu.constraint_name
                  AND tc.table_schema = kcu.table_schema
WHERE tc.table_name = 'book_authors'
  AND tc.constraint_type = 'PRIMARY KEY'
ORDER BY kcu.ordinal_position;



SELECT b.title,
       a.first_name,
       a.last_name
FROM book_authors AS ba
         JOIN books AS b
              ON ba.book_id = b.book_id
         JOIN authors AS a
              ON ba.author_id = a.author_id
ORDER BY b.title;



SELECT isbn,
       COUNT(*) AS duplicate_count
FROM books
WHERE isbn IS NOT NULL
GROUP BY isbn
HAVING COUNT(*) > 1;



SELECT LOWER(email) AS normalized_email,
       COUNT(*)     AS duplicate_count
FROM readers
WHERE email IS NOT NULL
GROUP BY LOWER(email)
HAVING COUNT(*) > 1;



SELECT inventory_number,
       COUNT(*) AS duplicate_count
FROM copies
GROUP BY inventory_number
HAVING COUNT(*) > 1;



SELECT tc.table_name,
       kcu.column_name,
       ccu.table_name  AS referenced_table,
       ccu.column_name AS referenced_column
FROM information_schema.table_constraints AS tc
         JOIN information_schema.key_column_usage AS kcu
              ON tc.constraint_name = kcu.constraint_name
                  AND tc.table_schema = kcu.table_schema
         JOIN information_schema.constraint_column_usage AS ccu
              ON ccu.constraint_name = tc.constraint_name
                  AND ccu.constraint_schema = tc.constraint_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
  AND tc.table_schema = 'public'
ORDER BY tc.table_name;



SELECT tc.table_name,
       tc.constraint_name,
       tc.constraint_type
FROM information_schema.table_constraints AS tc
WHERE tc.table_schema = 'public'
ORDER BY tc.table_name, tc.constraint_type;



SELECT b.title,
       p.name AS publisher_name,
       p.country,
       p.city
FROM books AS b
         LEFT JOIN publishers AS p
                   ON b.publisher_id = p.publisher_id
ORDER BY b.title;



SELECT l.loan_id,
       c.inventory_number,
       b.title,
       l.loan_date,
       l.due_date,
       l.return_date
FROM loans AS l
         JOIN copies AS c
              ON l.copy_id = c.copy_id
         JOIN books AS b
              ON c.book_id = b.book_id
ORDER BY l.loan_id;




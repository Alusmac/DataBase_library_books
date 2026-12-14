

BEGIN;



INSERT INTO publishers (name, country, city)
VALUES
    ('Penguin Books', 'United Kingdom', 'London'),
    ('HarperCollins', 'United States', 'New York'),
    ('Oxford University Press', 'United Kingdom', 'Oxford'),
    ('Vivat', 'Ukraine', 'Kharkiv');



INSERT INTO books (title, isbn, publication_year, publisher_id)
VALUES
    ('Pride and Prejudice', '9780141439518', 1813,
        (SELECT publisher_id FROM publishers WHERE name = 'Penguin Books')),

    ('1984', '9780451524935', 1949,
        (SELECT publisher_id FROM publishers WHERE name = 'Penguin Books')),

    ('Harry Potter and the Philosopher''s Stone', '9780747532699', 1997,
        (SELECT publisher_id FROM publishers WHERE name = 'Bloomsbury')),

    ('The Great Gatsby', '9780743273565', 1925,
        (SELECT publisher_id FROM publishers WHERE name = 'HarperCollins')),

    ('To Kill a Mockingbird', '9780061120084', 1960,
        (SELECT publisher_id FROM publishers WHERE name = 'HarperCollins')),

    ('The Little Prince', '9780156012195', 1943,
        (SELECT publisher_id FROM publishers WHERE name = 'Vivat')),

    ('Crime and Punishment', '9780140449136', 1866,
        (SELECT publisher_id FROM publishers WHERE name = 'Penguin Books')),

    ('The Hobbit', '9780547928227', 1937,
        (SELECT publisher_id FROM publishers WHERE name = 'HarperCollins'));



INSERT INTO authors (first_name, last_name, birth_date, country)
VALUES
    ('Jane', 'Austen', '1775-12-16', 'United Kingdom'),
    ('George', 'Orwell', '1903-06-25', 'United Kingdom'),
    ('J. K.', 'Rowling', '1965-07-31', 'United Kingdom'),
    ('F. Scott', 'Fitzgerald', '1896-09-24', 'United States'),
    ('Harper', 'Lee', '1926-04-28', 'United States'),
    ('Antoine', 'de Saint-Exupéry', '1900-06-29', 'France'),
    ('Fyodor', 'Dostoevsky', '1821-11-11', 'Russia'),
    ('J. R. R.', 'Tolkien', '1892-01-03', 'United Kingdom');



INSERT INTO book_authors (book_id, author_id)
SELECT b.book_id, a.author_id
FROM (
    VALUES
        ('Pride and Prejudice', 'Jane', 'Austen'),
        ('1984', 'George', 'Orwell'),
        ('The Great Gatsby', 'F. Scott', 'Fitzgerald'),
        ('To Kill a Mockingbird', 'Harper', 'Lee'),
        ('The Little Prince', 'Antoine', 'de Saint-Exupéry'),
        ('Crime and Punishment', 'Fyodor', 'Dostoevsky'),
        ('The Hobbit', 'J. R. R.', 'Tolkien')
) AS data(book_title, first_name, last_name)
JOIN books b ON b.title = data.book_title
JOIN authors a
    ON a.first_name = data.first_name
    AND a.last_name = data.last_name;



INSERT INTO book_authors (book_id, author_id)
SELECT b.book_id, a.author_id
FROM books b
CROSS JOIN authors a
WHERE b.title = 'Harry Potter and the Philosopher''s Stone'
  AND a.first_name = 'J. K.'
  AND a.last_name = 'Rowling';


INSERT INTO readers
    (first_name, last_name, email, phone, registration_date)
VALUES
    ('Anna', 'Smith', 'anna@example.com', '+4915111111111', CURRENT_DATE - 90),
    ('John', 'Brown', 'john@example.com', '+4915222222222', CURRENT_DATE - 60),
    ('Maria', 'Kovalenko', 'maria@example.com', '+4915333333333', CURRENT_DATE - 45),
    ('Peter', 'Wilson', 'peter@example.com', '+4915444444444', CURRENT_DATE - 30),
    ('Olena', 'Shevchenko', 'olena@example.com', '+4915555555555', CURRENT_DATE - 10);



INSERT INTO staff
    (first_name, last_name, position, email, hire_date)
VALUES
    ('David', 'Miller', 'Librarian', 'david@library.com', '2022-03-15'),
    ('Sophie', 'Taylor', 'Senior Librarian', 'sophie@library.com', '2020-06-01'),
    ('Michael', 'Clark', 'Administrator', 'michael@library.com', '2021-09-10');


INSERT INTO copies (book_id, inventory_number, status)
VALUES
    ((SELECT book_id FROM books WHERE title = 'Pride and Prejudice'), 'INV-1001', 'available'),
    ((SELECT book_id FROM books WHERE title = '1984'), 'INV-1002', 'borrowed'),
    ((SELECT book_id FROM books WHERE title = 'Harry Potter and the Philosopher''s Stone'), 'INV-1003', 'available'),
    ((SELECT book_id FROM books WHERE title = 'The Great Gatsby'), 'INV-1004', 'borrowed'),
    ((SELECT book_id FROM books WHERE title = 'To Kill a Mockingbird'), 'INV-1005', 'available'),
    ((SELECT book_id FROM books WHERE title = 'The Little Prince'), 'INV-1006', 'available'),
    ((SELECT book_id FROM books WHERE title = 'Crime and Punishment'), 'INV-1007', 'borrowed'),
    ((SELECT book_id FROM books WHERE title = 'The Hobbit'), 'INV-1008', 'available'),
    ((SELECT book_id FROM books WHERE title = '1984'), 'INV-1009', 'available'),
    ((SELECT book_id FROM books WHERE title = 'The Great Gatsby'), 'INV-1010', 'borrowed'),
    ((SELECT book_id FROM books WHERE title = 'The Little Prince'), 'INV-1011', 'available'),
    ((SELECT book_id FROM books WHERE title = 'The Hobbit'), 'INV-1012', 'available');



INSERT INTO loans
    (copy_id, reader_id, staff_id, loan_date, due_date, return_date)
VALUES
    (
        (SELECT copy_id FROM copies WHERE inventory_number = 'INV-1001'),
        (SELECT reader_id FROM readers WHERE email = 'anna@example.com'),
        (SELECT staff_id FROM staff WHERE email = 'david@library.com'),
        CURRENT_DATE - 40, CURRENT_DATE - 26, CURRENT_DATE - 25
    ),
    (
        (SELECT copy_id FROM copies WHERE inventory_number = 'INV-1002'),
        (SELECT reader_id FROM readers WHERE email = 'john@example.com'),
        (SELECT staff_id FROM staff WHERE email = 'sophie@library.com'),
        CURRENT_DATE - 10, CURRENT_DATE + 4, NULL
    ),
    (
        (SELECT copy_id FROM copies WHERE inventory_number = 'INV-1003'),
        (SELECT reader_id FROM readers WHERE email = 'maria@example.com'),
        (SELECT staff_id FROM staff WHERE email = 'david@library.com'),
        CURRENT_DATE - 30, CURRENT_DATE - 16, CURRENT_DATE - 15
    ),
    (
        (SELECT copy_id FROM copies WHERE inventory_number = 'INV-1004'),
        (SELECT reader_id FROM readers WHERE email = 'peter@example.com'),
        (SELECT staff_id FROM staff WHERE email = 'michael@library.com'),
        CURRENT_DATE - 30, CURRENT_DATE - 16, NULL
    ),
    (
        (SELECT copy_id FROM copies WHERE inventory_number = 'INV-1005'),
        (SELECT reader_id FROM readers WHERE email = 'olena@example.com'),
        (SELECT staff_id FROM staff WHERE email = 'sophie@library.com'),
        CURRENT_DATE - 25, CURRENT_DATE - 11, CURRENT_DATE - 5
    ),
    (
        (SELECT copy_id FROM copies WHERE inventory_number = 'INV-1007'),
        (SELECT reader_id FROM readers WHERE email = 'anna@example.com'),
        (SELECT staff_id FROM staff WHERE email = 'david@library.com'),
        CURRENT_DATE - 5, CURRENT_DATE + 9, NULL
    ),
    (
        (SELECT copy_id FROM copies WHERE inventory_number = 'INV-1010'),
        (SELECT reader_id FROM readers WHERE email = 'john@example.com'),
        (SELECT staff_id FROM staff WHERE email = 'michael@library.com'),
        CURRENT_DATE - 3, CURRENT_DATE + 11, NULL
    );



INSERT INTO fines (loan_id, amount, reason, payment_status, fine_date)
VALUES
    (
        (SELECT l.loan_id
         FROM loans l
         JOIN copies c ON c.copy_id = l.copy_id
         WHERE c.inventory_number = 'INV-1004'),
        15.00, 'Overdue book return', 'unpaid', CURRENT_DATE
    ),
    (
        (SELECT l.loan_id
         FROM loans l
         JOIN copies c ON c.copy_id = l.copy_id
         WHERE c.inventory_number = 'INV-1005'),
        5.00, 'Late return of book', 'paid', CURRENT_DATE - 5
    );



INSERT INTO audit_log
    (table_name, operation, record_id, old_data, new_data)
VALUES
    ('books', 'INSERT', 1, NULL,
        '{"title": "Pride and Prejudice"}'::JSONB),

    ('readers', 'INSERT', 1, NULL,
        '{"first_name": "Anna", "last_name": "Smith"}'::JSONB),

    ('loans', 'INSERT', 1, NULL,
        '{"inventory_number": "INV-1001"}'::JSONB);


COMMIT;




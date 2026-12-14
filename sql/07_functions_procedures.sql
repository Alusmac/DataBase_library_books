CREATE OR REPLACE FUNCTION count_books_by_author(
    p_author_id INTEGER
)
    RETURNS INTEGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    v_books_count INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO v_books_count
    FROM book_authors
    WHERE author_id = p_author_id;

    RETURN v_books_count;
END;
$$;



CREATE OR REPLACE FUNCTION count_active_loans(
    p_reader_id INTEGER
)
    RETURNS INTEGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    v_loans_count INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO v_loans_count
    FROM loans
    WHERE reader_id = p_reader_id
      AND return_date IS NULL;

    RETURN v_loans_count;
END;
$$;



CREATE OR REPLACE FUNCTION get_book_details(
    p_book_id INTEGER
)
    RETURNS TABLE
            (
                book_title     TEXT,
                author_name    TEXT,
                publisher_name TEXT
            )
    LANGUAGE plpgsql
AS
$$
BEGIN
    RETURN QUERY
        SELECT b.title::TEXT,
               CONCAT_WS(' ', a.first_name, a.last_name)::TEXT,
               p.name::TEXT
        FROM books b
                 LEFT JOIN book_authors ba
                           ON b.book_id = ba.book_id
                 LEFT JOIN authors a
                           ON ba.author_id = a.author_id
                 LEFT JOIN publishers p
                           ON b.publisher_id = p.publisher_id
        WHERE b.book_id = p_book_id;
END;
$$;



CREATE OR REPLACE FUNCTION calculate_fine(
    p_loan_id INTEGER,
    p_daily_rate NUMERIC DEFAULT 1.00
)
    RETURNS NUMERIC
    LANGUAGE plpgsql
AS
$$
DECLARE
    v_fine_amount NUMERIC;
BEGIN
    IF p_daily_rate < 0 THEN
        RAISE EXCEPTION 'Daily rate cannot be negative';
    END IF;

    SELECT GREATEST(CURRENT_DATE - due_date, 0) * p_daily_rate
    INTO v_fine_amount
    FROM loans
    WHERE loan_id = p_loan_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Loan with ID % does not exist', p_loan_id;
    END IF;

    RETURN v_fine_amount;
END;
$$;



CREATE OR REPLACE PROCEDURE issue_book(
    p_copy_id INTEGER,
    p_reader_id INTEGER,
    p_staff_id INTEGER,
    p_due_date DATE
)
    LANGUAGE plpgsql
AS
$$
DECLARE
    v_status VARCHAR(30);
BEGIN

    SELECT status
    INTO v_status
    FROM copies
    WHERE copy_id = p_copy_id
        FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Copy with ID % does not exist', p_copy_id;
    END IF;


    IF v_status <> 'available' THEN
        RAISE EXCEPTION 'This book copy is not available';
    END IF;


    IF p_due_date < CURRENT_DATE THEN
        RAISE EXCEPTION 'Due date cannot be in the past';
    END IF;


    INSERT INTO loans (copy_id,
                       reader_id,
                       staff_id,
                       loan_date,
                       due_date)
    VALUES (p_copy_id,
            p_reader_id,
            p_staff_id,
            CURRENT_DATE,
            p_due_date);


    UPDATE copies
    SET status = 'borrowed'
    WHERE copy_id = p_copy_id;

    RAISE NOTICE 'Book issued successfully';

END;
$$;



CREATE OR REPLACE PROCEDURE return_book(
    p_loan_id INTEGER
)
    LANGUAGE plpgsql
AS
$$
DECLARE
    v_copy_id INTEGER;
BEGIN

    SELECT copy_id
    INTO v_copy_id
    FROM loans
    WHERE loan_id = p_loan_id
      AND return_date IS NULL
        FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION
            'Active loan with ID % does not exist',
            p_loan_id;
    END IF;


    UPDATE loans
    SET return_date = CURRENT_DATE
    WHERE loan_id = p_loan_id;


    UPDATE copies
    SET status = 'available'
    WHERE copy_id = v_copy_id;

    RAISE NOTICE 'Book returned successfully';

END;
$$;



SELECT count_books_by_author(1);


SELECT count_active_loans(1);


SELECT *
FROM get_book_details(1);


SELECT calculate_fine(1);


SELECT calculate_fine(1, 2.50);



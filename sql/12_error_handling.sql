

DO $$
BEGIN
    RAISE NOTICE 'Library database is working!';
END;
$$;




DO $$
BEGIN
    RAISE WARNING 'This is a test warning!';
END;
$$;




DO $$
BEGIN
    RAISE EXCEPTION 'This is a test exception!';
END;
$$;




DO $$
BEGIN
    PERFORM 10 / 0;

EXCEPTION
    WHEN division_by_zero THEN
        RAISE NOTICE 'Error handled: division by zero!';
END;
$$;




DO $$
BEGIN
    PERFORM 10 / 0;

EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Error code: %', SQLSTATE;
        RAISE NOTICE 'Error message: %', SQLERRM;
END;
$$;




CREATE OR REPLACE FUNCTION safe_get_book_details(
    p_book_id INTEGER
)
RETURNS TABLE (
    book_title TEXT,
    author_name TEXT,
    publisher_name TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_book_id IS NULL OR p_book_id <= 0 THEN
        RAISE EXCEPTION 'Invalid book ID: %', p_book_id;
    END IF;

    RETURN QUERY
    SELECT
        b.title::TEXT,
        CONCAT(a.first_name, ' ', a.last_name)::TEXT,
        p.name::TEXT
    FROM books AS b
    LEFT JOIN book_authors AS ba
        ON b.book_id = ba.book_id
    LEFT JOIN authors AS a
        ON ba.author_id = a.author_id
    LEFT JOIN publishers AS p
        ON b.publisher_id = p.publisher_id
    WHERE b.book_id = p_book_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Book with ID % does not exist', p_book_id;
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Could not retrieve book details: %', SQLERRM;
        RAISE;
END;
$$;



SELECT *
FROM safe_get_book_details(1);




CREATE OR REPLACE PROCEDURE safe_issue_book(
    p_copy_id INTEGER,
    p_reader_id INTEGER,
    p_staff_id INTEGER,
    p_due_date DATE
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_status VARCHAR(30);
BEGIN

    IF p_copy_id IS NULL
       OR p_reader_id IS NULL
       OR p_staff_id IS NULL
       OR p_due_date IS NULL THEN
        RAISE EXCEPTION 'All parameters are required';
    END IF;

    IF p_due_date < CURRENT_DATE THEN
        RAISE EXCEPTION 'Due date cannot be in the past';
    END IF;


    SELECT status
    INTO v_status
    FROM copies
    WHERE copy_id = p_copy_id
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Copy with ID % does not exist', p_copy_id;
    END IF;

    IF v_status <> 'available' THEN
        RAISE EXCEPTION 'Copy % is not available', p_copy_id;
    END IF;


    IF NOT EXISTS (
        SELECT 1
        FROM readers
        WHERE reader_id = p_reader_id
    ) THEN
        RAISE EXCEPTION 'Reader % does not exist', p_reader_id;
    END IF;


    IF NOT EXISTS (
        SELECT 1
        FROM staff
        WHERE staff_id = p_staff_id
    ) THEN
        RAISE EXCEPTION 'Staff member % does not exist', p_staff_id;
    END IF;


    INSERT INTO loans (
        copy_id,
        reader_id,
        staff_id,
        loan_date,
        due_date
    )
    VALUES (
        p_copy_id,
        p_reader_id,
        p_staff_id,
        CURRENT_DATE,
        p_due_date
    );

    RAISE NOTICE 'Book copy % successfully issued', p_copy_id;

EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Could not issue book: %', SQLERRM;
        RAISE;
END;
$$;




SELECT
    routine_name,
    routine_type
FROM information_schema.routines
WHERE routine_schema = 'public'
  AND routine_name IN (
      'safe_get_book_details',
      'safe_issue_book'
  )
ORDER BY routine_name;



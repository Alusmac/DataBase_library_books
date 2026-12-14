CREATE OR REPLACE FUNCTION log_table_changes()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    v_old_data    JSONB;
    v_new_data    JSONB;
    v_record_data JSONB;
    v_record_id   INTEGER;
    v_id_column   TEXT;
BEGIN
    IF TG_OP = 'INSERT' THEN
        v_new_data := to_jsonb(NEW);
        v_record_data := v_new_data;

    ELSIF TG_OP = 'UPDATE' THEN
        v_old_data := to_jsonb(OLD);
        v_new_data := to_jsonb(NEW);
        v_record_data := v_new_data;

    ELSIF TG_OP = 'DELETE' THEN
        v_old_data := to_jsonb(OLD);
        v_record_data := v_old_data;
    END IF;


    v_id_column := CASE TG_TABLE_NAME
                       WHEN 'books' THEN 'book_id'
                       WHEN 'readers' THEN 'reader_id'
                       WHEN 'copies' THEN 'copy_id'
                       WHEN 'loans' THEN 'loan_id'
                       WHEN 'fines' THEN 'fine_id'
                       ELSE NULL
        END;


    IF v_id_column IS NOT NULL THEN
        v_record_id := (v_record_data ->> v_id_column)::INTEGER;
    END IF;


    INSERT INTO audit_log (table_name,
                           operation,
                           record_id,
                           changed_at,
                           changed_by,
                           old_data,
                           new_data)
    VALUES (TG_TABLE_NAME,
            TG_OP,
            v_record_id,
            CURRENT_TIMESTAMP,
            CURRENT_USER,
            v_old_data,
            v_new_data);


    RETURN NULL;
END;
$$;



DROP TRIGGER IF EXISTS audit_books_trigger ON books;

CREATE TRIGGER audit_books_trigger
    AFTER INSERT OR UPDATE OR DELETE
    ON books
    FOR EACH ROW
EXECUTE FUNCTION log_table_changes();


DROP TRIGGER IF EXISTS audit_readers_trigger ON readers;

CREATE TRIGGER audit_readers_trigger
    AFTER INSERT OR UPDATE OR DELETE
    ON readers
    FOR EACH ROW
EXECUTE FUNCTION log_table_changes();


DROP TRIGGER IF EXISTS audit_copies_trigger ON copies;

CREATE TRIGGER audit_copies_trigger
    AFTER INSERT OR UPDATE OR DELETE
    ON copies
    FOR EACH ROW
EXECUTE FUNCTION log_table_changes();


DROP TRIGGER IF EXISTS audit_loans_trigger ON loans;

CREATE TRIGGER audit_loans_trigger
    AFTER INSERT OR UPDATE OR DELETE
    ON loans
    FOR EACH ROW
EXECUTE FUNCTION log_table_changes();


DROP TRIGGER IF EXISTS audit_fines_trigger ON fines;

CREATE TRIGGER audit_fines_trigger
    AFTER INSERT OR UPDATE OR DELETE
    ON fines
    FOR EACH ROW
EXECUTE FUNCTION log_table_changes();



CREATE OR REPLACE FUNCTION update_copy_status_after_loan()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN
    IF TG_OP = 'INSERT' THEN

        UPDATE copies
        SET status = 'borrowed'
        WHERE copy_id = NEW.copy_id;

    ELSIF TG_OP = 'UPDATE'
        AND OLD.return_date IS NULL
        AND NEW.return_date IS NOT NULL THEN

        UPDATE copies
        SET status = 'available'
        WHERE copy_id = NEW.copy_id;

    END IF;

    RETURN NEW;
END;
$$;



DROP TRIGGER IF EXISTS loan_status_trigger ON loans;

CREATE TRIGGER loan_status_trigger
    AFTER INSERT OR UPDATE OF return_date
    ON loans
    FOR EACH ROW
EXECUTE FUNCTION update_copy_status_after_loan();



CREATE OR REPLACE FUNCTION check_copy_availability()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    v_status VARCHAR(30);
BEGIN
    SELECT status
    INTO v_status
    FROM copies
    WHERE copy_id = NEW.copy_id
        FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION
            'Copy with ID % does not exist',
            NEW.copy_id;
    END IF;

    IF v_status <> 'available' THEN
        RAISE EXCEPTION
            'Copy with ID % is not available',
            NEW.copy_id;
    END IF;

    RETURN NEW;
END;
$$;



DROP TRIGGER IF EXISTS check_copy_availability_trigger ON loans;

CREATE TRIGGER check_copy_availability_trigger
    BEFORE INSERT
    ON loans
    FOR EACH ROW
EXECUTE FUNCTION check_copy_availability();



INSERT INTO readers (first_name,
                     last_name,
                     email,
                     phone)
VALUES ('Test',
        'Reader',
        'test.reader@example.com',
        '+490000000000');



SELECT *
FROM audit_log
WHERE table_name = 'readers'
ORDER BY log_id DESC
LIMIT 5;



UPDATE readers
SET phone = '+491111111111'
WHERE email = 'test.reader@example.com';



SELECT table_name,
       operation,
       record_id,
       old_data,
       new_data
FROM audit_log
WHERE table_name = 'readers'
ORDER BY log_id DESC
LIMIT 5;



DELETE
FROM readers
WHERE email = 'test.reader@example.com';



SELECT table_name,
       operation,
       record_id,
       old_data,
       new_data
FROM audit_log
WHERE table_name = 'readers'
ORDER BY log_id DESC
LIMIT 5;



SELECT trigger_name,
       event_object_table,
       action_timing,
       event_manipulation
FROM information_schema.triggers
WHERE trigger_schema = 'public'
ORDER BY event_object_table, trigger_name;




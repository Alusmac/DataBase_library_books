CREATE TABLE publishers
(
    publisher_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name         VARCHAR(150) NOT NULL,
    country      VARCHAR(100),
    city         VARCHAR(100)
);



CREATE TABLE books
(
    book_id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title            VARCHAR(255) NOT NULL,
    isbn             VARCHAR(20) UNIQUE,
    publication_year INTEGER,
    publisher_id     INTEGER,

    FOREIGN KEY (publisher_id)
        REFERENCES publishers (publisher_id)
);



CREATE TABLE authors
(
    author_id  INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name  VARCHAR(100) NOT NULL,
    birth_date DATE,
    country    VARCHAR(100)
);



CREATE TABLE book_authors
(
    book_id   INTEGER NOT NULL,
    author_id INTEGER NOT NULL,

    PRIMARY KEY (book_id, author_id),

    FOREIGN KEY (book_id)
        REFERENCES books (book_id),

    FOREIGN KEY (author_id)
        REFERENCES authors (author_id)
);



CREATE TABLE readers
(
    reader_id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name        VARCHAR(100) NOT NULL,
    last_name         VARCHAR(100) NOT NULL,
    email             VARCHAR(150) UNIQUE,
    phone             VARCHAR(20),
    registration_date DATE DEFAULT CURRENT_DATE
);



CREATE TABLE staff
(
    staff_id   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name  VARCHAR(100) NOT NULL,
    position   VARCHAR(100),
    email      VARCHAR(150) UNIQUE,
    hire_date  DATE DEFAULT CURRENT_DATE
);



CREATE TABLE copies
(
    copy_id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    book_id          INTEGER            NOT NULL,
    inventory_number VARCHAR(50) UNIQUE NOT NULL,
    status           VARCHAR(30)        NOT NULL DEFAULT 'available',

    FOREIGN KEY (book_id)
        REFERENCES books (book_id),

    CHECK (status IN ('available', 'borrowed', 'damaged', 'lost'))
);



CREATE TABLE loans
(
    loan_id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    copy_id     INTEGER NOT NULL,
    reader_id   INTEGER NOT NULL,
    staff_id    INTEGER NOT NULL,
    loan_date   DATE    NOT NULL DEFAULT CURRENT_DATE,
    due_date    DATE    NOT NULL,
    return_date DATE,

    FOREIGN KEY (copy_id)
        REFERENCES copies (copy_id),

    FOREIGN KEY (reader_id)
        REFERENCES readers (reader_id),

    FOREIGN KEY (staff_id)
        REFERENCES staff (staff_id),

    CHECK (due_date >= loan_date),
    CHECK (return_date IS NULL OR return_date >= loan_date)
);



CREATE TABLE fines
(
    fine_id        INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    loan_id        INTEGER        NOT NULL,
    amount         NUMERIC(10, 2) NOT NULL,
    reason         VARCHAR(255),
    payment_status VARCHAR(30)    NOT NULL DEFAULT 'unpaid',
    fine_date      DATE                    DEFAULT CURRENT_DATE,

    FOREIGN KEY (loan_id)
        REFERENCES loans (loan_id),

    CHECK (amount >= 0),
    CHECK (payment_status IN ('unpaid', 'paid'))
);



CREATE TABLE audit_log
(
    log_id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation  VARCHAR(20)  NOT NULL,
    record_id  INTEGER,
    changed_at TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    old_data   JSONB,
    new_data   JSONB
);

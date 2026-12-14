

CREATE SCHEMA IF NOT EXISTS archive;
CREATE SCHEMA IF NOT EXISTS analytics;




DROP TABLE IF EXISTS public.loans_partitioned CASCADE;

CREATE TABLE public.loans_partitioned (
    loan_id INTEGER NOT NULL,
    copy_id INTEGER NOT NULL,
    reader_id INTEGER NOT NULL,
    staff_id INTEGER NOT NULL,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,

    PRIMARY KEY (loan_id, loan_date)
)
PARTITION BY RANGE (loan_date);




CREATE TABLE public.loans_2025
PARTITION OF public.loans_partitioned
FOR VALUES FROM ('2025-01-01') TO ('2026-01-01');


CREATE TABLE public.loans_2026
PARTITION OF public.loans_partitioned
FOR VALUES FROM ('2026-01-01') TO ('2027-01-01');




CREATE TABLE public.loans_default
PARTITION OF public.loans_partitioned
DEFAULT;




INSERT INTO public.loans_partitioned
(loan_id, copy_id, reader_id, staff_id,
 loan_date, due_date, return_date)
VALUES
(101, 1, 1, 1, '2025-02-10', '2025-02-24', '2025-02-20'),
(102, 2, 2, 1, '2025-06-15', '2025-06-29', NULL),
(103, 3, 3, 2, '2026-01-12', '2026-01-26', NULL),
(104, 4, 4, 2, '2026-05-20', '2026-06-03', NULL);




SELECT *
FROM public.loans_partitioned
ORDER BY loan_date;




SELECT
    tableoid::regclass AS partition_name,
    loan_id,
    loan_date,
    reader_id
FROM public.loans_partitioned
ORDER BY loan_date;




SELECT
    EXTRACT(YEAR FROM loan_date) AS loan_year,
    COUNT(*) AS total_loans
FROM public.loans_partitioned
GROUP BY EXTRACT(YEAR FROM loan_date)
ORDER BY loan_year;




EXPLAIN
SELECT *
FROM public.loans_partitioned
WHERE loan_date >= '2026-01-01'
  AND loan_date < '2027-01-01';




SELECT
    parent.relname AS parent_table,
    child.relname AS partition_name
FROM pg_inherits
JOIN pg_class parent
    ON pg_inherits.inhparent = parent.oid
JOIN pg_class child
    ON pg_inherits.inhrelid = child.oid
WHERE parent.relname = 'loans_partitioned';




SELECT schema_name
FROM information_schema.schemata
WHERE schema_name IN ('public', 'archive', 'analytics')
ORDER BY schema_name;




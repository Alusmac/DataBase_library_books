

CREATE TABLE IF NOT EXISTS backups (
    backup_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    file_name VARCHAR(255) NOT NULL,
    backup_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    file_size BIGINT,
    checksum VARCHAR(128),
    backup_type VARCHAR(30) NOT NULL,
    retention_until DATE,
    status VARCHAR(30) DEFAULT 'completed',

    CHECK (backup_type IN ('daily', 'weekly', 'monthly')),
    CHECK (status IN ('completed', 'failed'))
);



INSERT INTO backups (
    file_name,
    backup_date,
    file_size,
    checksum,
    backup_type,
    retention_until,
    status
)
VALUES
(
    'library_daily_backup.dump',
    CURRENT_TIMESTAMP,
    102400,
    'example_sha256_daily',
    'daily',
    CURRENT_DATE + INTERVAL '7 days',
    'completed'
),
(
    'library_weekly_backup.dump',
    CURRENT_TIMESTAMP,
    204800,
    'example_sha256_weekly',
    'weekly',
    CURRENT_DATE + INTERVAL '28 days',
    'completed'
),
(
    'library_monthly_backup.dump',
    CURRENT_TIMESTAMP,
    307200,
    'example_sha256_monthly',
    'monthly',
    CURRENT_DATE + INTERVAL '12 months',
    'completed'
);



SELECT *
FROM backups
ORDER BY backup_date DESC;



SELECT
    backup_type,
    COUNT(*) AS total_backups
FROM backups
GROUP BY backup_type;



SELECT *
FROM backups
WHERE retention_until < CURRENT_DATE;

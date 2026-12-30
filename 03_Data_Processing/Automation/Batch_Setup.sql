-- Enabling foreign key enforcement
PRAGMA foreign_keys = ON;

-- Creating the staging table for new sales
CREATE TABLE IF NOT EXISTS batch_sales (
    source_row INTEGER PRIMARY KEY,
    sale_id TEXT,
    sale_date TEXT,
    product_id TEXT,
    quantity TEXT,
    unit_price TEXT,
    amount_paid TEXT,
    payment_method TEXT
);

-- Creating the processing log
CREATE TABLE IF NOT EXISTS batch_runs (
    run_id INTEGER PRIMARY KEY,
    processed_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    input_count INTEGER NOT NULL,
    sales_before INTEGER NOT NULL,
    sales_after INTEGER
);

-- Creating the record-level audit log
CREATE TABLE IF NOT EXISTS batch_audit (
    run_id INTEGER NOT NULL REFERENCES batch_runs(run_id),
    source_row INTEGER NOT NULL,
    sale_id TEXT,
    reason TEXT NOT NULL,
    PRIMARY KEY (run_id, source_row)
);

-- Standardising the new sales without changing the staging records
CREATE VIEW IF NOT EXISTS batch_clean_sales AS
SELECT
    source_row,
    TRIM(sale_id) AS sale_id,
    CASE
        WHEN TRIM(sale_date) LIKE '__/__/____'
        THEN SUBSTR(TRIM(sale_date), 7, 4) || '-' ||
             SUBSTR(TRIM(sale_date), 4, 2) || '-' ||
             SUBSTR(TRIM(sale_date), 1, 2)
        ELSE TRIM(sale_date)
    END AS sale_date,
    TRIM(product_id) AS product_id,
    TRIM(quantity) AS quantity,
    TRIM(unit_price) AS unit_price,
    TRIM(amount_paid) AS amount_paid,
    CASE UPPER(TRIM(payment_method))
        WHEN 'CASH' THEN 'Cash'
        WHEN 'CARD' THEN 'Card'
        WHEN 'EFT' THEN 'EFT'
        WHEN 'UNPAID' THEN 'Unpaid'
        ELSE TRIM(payment_method)
    END AS payment_method
FROM batch_sales;

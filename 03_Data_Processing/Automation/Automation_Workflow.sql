-- Enabling foreign key enforcement before starting the transaction
PRAGMA foreign_keys = ON;

-- Starting the batch transaction
BEGIN TRANSACTION;

-- Recording the number of incoming and existing sales
INSERT INTO batch_runs (input_count, sales_before)
SELECT
    (SELECT COUNT(*) FROM batch_sales),
    (SELECT COUNT(*) FROM sales);

-- Checking each record and logging its first exclusion reason
INSERT INTO batch_audit (run_id, source_row, sale_id, reason)
SELECT
    (SELECT MAX(run_id) FROM batch_runs),
    source_row,
    sale_id,
    CASE
        WHEN COALESCE(sale_id, '') = ''
            THEN 'Missing invoice ID'
        WHEN sale_id IN (SELECT sale_id FROM sales)
            THEN 'Duplicate existing invoice'
        WHEN source_row NOT IN (
            SELECT MIN(source_row)
            FROM batch_clean_sales
            GROUP BY sale_id
        )
            THEN 'Duplicate within batch'
        WHEN COALESCE(sale_date, '') = ''
            THEN 'Missing sale date'
        WHEN date(sale_date, '+0 days') IS NULL
             OR date(sale_date, '+0 days') <> sale_date
            THEN 'Invalid sale date'
        WHEN COALESCE(product_id, '') = ''
             OR product_id NOT IN (SELECT product_id FROM products)
            THEN 'Unknown product'
        WHEN COALESCE(quantity, '') = ''
             OR quantity GLOB '*[^0-9]*'
             OR CAST(quantity AS INTEGER) <= 0
            THEN 'Invalid quantity'
        WHEN COALESCE(unit_price, '') = ''
             OR unit_price GLOB '*[^0-9.]*'
             OR unit_price NOT GLOB '*[0-9]*'
             OR unit_price GLOB '*.*.*'
             OR CAST(unit_price AS REAL) <= 0
            THEN 'Invalid unit price'
        WHEN COALESCE(amount_paid, '') = ''
             OR amount_paid GLOB '*[^0-9.]*'
             OR amount_paid NOT GLOB '*[0-9]*'
             OR amount_paid GLOB '*.*.*'
            THEN 'Invalid payment amount'
        WHEN CAST(amount_paid AS REAL) >
             CAST(quantity AS INTEGER) * CAST(unit_price AS REAL)
            THEN 'Payment exceeds invoice'
        WHEN COALESCE(payment_method, '') NOT IN ('Cash', 'Card', 'EFT', 'Unpaid')
            THEN 'Invalid payment method'
        WHEN payment_method = 'Unpaid' AND CAST(amount_paid AS REAL) <> 0
            THEN 'Unpaid invoice has payment'
        ELSE 'Accepted'
    END
FROM batch_clean_sales;

-- Migrating sales that passed validation
INSERT INTO sales (
    sale_id, sale_date, product_id, quantity,
    unit_price, amount_paid, payment_method
)
SELECT
    sale_id,
    sale_date,
    product_id,
    CAST(quantity AS INTEGER),
    CAST(unit_price AS REAL),
    CAST(amount_paid AS REAL),
    payment_method
FROM batch_clean_sales
WHERE source_row IN (
    SELECT source_row
    FROM batch_audit
    WHERE run_id = (SELECT MAX(run_id) FROM batch_runs)
      AND reason = 'Accepted'
);

-- Recording the number of sales after migration
UPDATE batch_runs
SET sales_after = (SELECT COUNT(*) FROM sales)
WHERE run_id = (SELECT MAX(run_id) FROM batch_runs);

-- Saving the completed batch
COMMIT;

-- Checking for foreign key violations
PRAGMA foreign_key_check;

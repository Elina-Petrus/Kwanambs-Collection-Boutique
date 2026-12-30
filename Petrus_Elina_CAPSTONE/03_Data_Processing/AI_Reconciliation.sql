-- Checking the number and total value of integrated receipt records
SELECT
    COUNT(*),
    SUM(expenses.amount)
FROM ai_receipt_register
JOIN expenses
    ON ai_receipt_register.expense_id = expenses.expense_id;

-- Checking the original expense count separately from AI expenses
SELECT COUNT(*)
FROM expenses
WHERE expense_id NOT IN (
    SELECT expense_id
    FROM ai_receipt_register
);

-- Reconciling the original 1,000 raw records
WITH raw_count AS (
    SELECT (SELECT COUNT(*) FROM raw_sales) +
           (SELECT COUNT(*) FROM raw_suppliers) +
           (SELECT COUNT(*) FROM raw_products) +
           (SELECT COUNT(*) FROM raw_stock_receipts) +
           (SELECT COUNT(*) FROM raw_expenses) AS original_raw
),
business_count AS (
    SELECT (SELECT COUNT(*) FROM sales) +
           (SELECT COUNT(*) FROM suppliers) +
           (SELECT COUNT(*) FROM products) +
           (SELECT COUNT(*) FROM stock_receipts) +
           (SELECT COUNT(*) FROM expenses) AS current_business
)
SELECT
    original_raw,
    current_business - (SELECT COUNT(*) FROM ai_receipt_register) AS initial_accepted,
    (SELECT COUNT(*) FROM exception_log) AS initial_excluded,
    original_raw - current_business +
        (SELECT COUNT(*) FROM ai_receipt_register) -
        (SELECT COUNT(*) FROM exception_log) AS unaccounted
FROM raw_count, business_count;

-- Checking the original reporting period
SELECT SUM(amount)
FROM expenses
WHERE expense_date BETWEEN '2026-01-01' AND '2026-06-30';

-- Checking referential integrity and database integrity
PRAGMA foreign_key_check;
PRAGMA integrity_check;

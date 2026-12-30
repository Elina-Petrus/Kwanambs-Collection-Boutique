-- Checking that the new batch has 12 staged records
SELECT COUNT(*) AS staged_records
FROM batch_sales;

-- Checking that the five accepted invoices appear in the sales table
SELECT
    sale_id,
    sale_date,
    product_id,
    quantity,
    unit_price,
    amount_paid,
    payment_method
FROM sales
WHERE sale_id IN ('INV0711', 'INV0712', 'INV0713', 'INV0714', 'INV0715')
ORDER BY sale_id;

-- Checking that the invalid invoices were not migrated
SELECT COUNT(*) AS invalid_invoices_migrated
FROM sales
WHERE sale_id IN ('INV0716', 'INV0717', 'INV0718', 'INV0719', 'INV0720');

-- Checking for duplicate invoice IDs
SELECT
    sale_id,
    COUNT(*) AS invoice_count
FROM sales
GROUP BY sale_id
HAVING COUNT(*) > 1;

-- Checking the total sales after processing
SELECT
    COUNT(*) AS invoice_count,
    ROUND(SUM(quantity * unit_price), 2) AS revenue,
    ROUND(SUM(quantity * unit_price - amount_paid), 2) AS outstanding
FROM sales
WHERE sale_date >= '2026-01-01'
  AND sale_date < '2026-08-01';

-- Checking the foreign key relationships
PRAGMA foreign_key_check;

-- Checking database integrity
PRAGMA integrity_check;

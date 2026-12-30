-- Kwanambs Collection Boutique
-- Raw data profiling
-- Purpose: Inspecting source data before cleaning or migration
-- Running each statement separately to view its results

PRAGMA foreign_keys = ON;

-- SECTION A: Inspecting source structure

-- Inspecting the columns and data types in raw_sales
PRAGMA table_info(raw_sales);

-- Previewing the first 10 records in raw_sales
SELECT *
FROM raw_sales
LIMIT 10;

-- Inspecting the columns and data types in raw_suppliers
PRAGMA table_info(raw_suppliers);

-- Previewing the first 10 records in raw_suppliers
SELECT *
FROM raw_suppliers
LIMIT 10;

-- Inspecting the columns and data types in raw_products
PRAGMA table_info(raw_products);

-- Previewing the first 10 records in raw_products
SELECT *
FROM raw_products
LIMIT 10;

-- Inspecting the columns and data types in raw_stock_receipts
PRAGMA table_info(raw_stock_receipts);

-- Previewing the first 10 records in raw_stock_receipts
SELECT *
FROM raw_stock_receipts
LIMIT 10;

-- Inspecting the columns and data types in raw_expenses
PRAGMA table_info(raw_expenses);

-- Previewing the first 10 records in raw_expenses
SELECT *
FROM raw_expenses
LIMIT 10;

-- SECTION B: Source record counts

-- 01. Checking sales rows
SELECT COUNT(*)
FROM raw_sales;
-- Observed result: 711 records

-- 02. Checking supplier rows
SELECT COUNT(*)
FROM raw_suppliers;
-- Observed result: 6 records

-- 03. Checking product rows
SELECT COUNT(*)
FROM raw_products;
-- Observed result: 30 records

-- 04. Checking stock receipt rows
SELECT COUNT(*)
FROM raw_stock_receipts;
-- Observed result: 180 records

-- 05. Checking expense rows
SELECT COUNT(*)
FROM raw_expenses;
-- Observed result: 73 records

-- SECTION C: Duplicate checks
-- Counts represent excess rows; source identifiers are nonblank

-- 06. Checking for duplicate sale IDs
SELECT COUNT(*) - COUNT(DISTINCT sale_id)
FROM raw_sales;
-- Observed result: 1 records

-- 07. Checking for duplicate expense IDs
SELECT COUNT(*) - COUNT(DISTINCT expense_id)
FROM raw_expenses;
-- Observed result: 1 records

-- 08. Checking for duplicate product IDs
SELECT COUNT(*) - COUNT(DISTINCT product_id)
FROM raw_products;
-- Observed result: 0 records

-- 09. Checking for duplicate supplier IDs
SELECT COUNT(*) - COUNT(DISTINCT supplier_id)
FROM raw_suppliers;
-- Observed result: 0 records

-- 10. Checking for duplicate receipt IDs
SELECT COUNT(*) - COUNT(DISTINCT receipt_id)
FROM raw_stock_receipts;
-- Observed result: 0 records

-- SECTION D: Completeness, consistency and validity checks

-- 11. Checking for missing sale dates
SELECT COUNT(*)
FROM raw_sales
WHERE COALESCE(TRIM(sale_date), '') = '';
-- Observed result: 1 records

-- 12. Checking non-ISO nonblank sale dates
SELECT COUNT(*)
FROM raw_sales
WHERE TRIM(sale_date) <> ''
  AND sale_date NOT GLOB '????-??-??';
-- Observed result: 1 records

-- 13. Checking nonpositive sale quantities
SELECT COUNT(*)
FROM raw_sales
WHERE CAST(quantity AS REAL) <= 0;
-- Observed result: 1 records

-- 14. Checking unknown sale products
SELECT COUNT(*)
FROM raw_sales
WHERE NOT EXISTS (
    SELECT 1
    FROM raw_products
    WHERE raw_products.product_id = raw_sales.product_id
);
-- Observed result: 1 records

-- 15. Checking overpayments on positive sales
SELECT COUNT(*)
FROM raw_sales
WHERE CAST(quantity AS REAL) > 0
  AND CAST(amount_paid AS REAL) >
      CAST(quantity AS REAL) * CAST(unit_price AS REAL);
-- Observed result: 1 records

-- 16. Checking negative payments
SELECT COUNT(*)
FROM raw_sales
WHERE CAST(amount_paid AS REAL) < 0;
-- Observed result: 0 records

-- 17. Checking for inconsistent payment methods
SELECT COUNT(*)
FROM raw_sales
WHERE payment_method NOT IN ('Cash', 'Card', 'EFT', 'Unpaid');
-- Observed result: 1 records

-- 18. Checking nonpositive expenses
SELECT COUNT(*)
FROM raw_expenses
WHERE CAST(amount AS REAL) <= 0;
-- Observed result: 1 records

-- 19. Checking unknown product suppliers
SELECT COUNT(*)
FROM raw_products
WHERE NOT EXISTS (
    SELECT 1
    FROM raw_suppliers
    WHERE raw_suppliers.supplier_id = raw_products.supplier_id
);
-- Observed result: 0 records

-- 20. Checking unknown receipt products
SELECT COUNT(*)
FROM raw_stock_receipts
WHERE NOT EXISTS (
    SELECT 1
    FROM raw_products
    WHERE raw_products.product_id = raw_stock_receipts.product_id
);
-- Observed result: 1 records

-- 21. Checking stock receipts with nonpositive quantities
SELECT COUNT(*)
FROM raw_stock_receipts
WHERE CAST(quantity AS REAL) <= 0;
-- Observed result: 0 records

-- SECTION E: Inspecting individual problem records
-- Identifying repeated sale IDs and their frequency
SELECT sale_id, COUNT(*)
FROM raw_sales
GROUP BY sale_id
HAVING COUNT(*) > 1;

-- Identifying repeated expense IDs and their frequency
SELECT expense_id, COUNT(*)
FROM raw_expenses
GROUP BY expense_id
HAVING COUNT(*) > 1;

-- Inspecting payment method variants
SELECT payment_method, COUNT(*)
FROM raw_sales
GROUP BY payment_method;

-- Inspecting missing dates and dates that do not match the ISO format
SELECT source_row, sale_id, sale_date
FROM raw_sales
WHERE sale_date IS NULL
   OR TRIM(sale_date) = ''
   OR sale_date NOT GLOB '????-??-??';

-- Identifying sales with no matching product
SELECT raw_sales.*
FROM raw_sales
LEFT JOIN raw_products
    ON raw_sales.product_id = raw_products.product_id
WHERE raw_products.product_id IS NULL;

-- Identifying stock receipts with no matching product
SELECT raw_stock_receipts.*
FROM raw_stock_receipts
LEFT JOIN raw_products
    ON raw_stock_receipts.product_id = raw_products.product_id
WHERE raw_products.product_id IS NULL;

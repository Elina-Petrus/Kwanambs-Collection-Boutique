-- Standardising suppliers records without changing raw data
DROP VIEW IF EXISTS clean_suppliers;
CREATE VIEW clean_suppliers AS
SELECT source_row,
    TRIM(supplier_id) AS supplier_id,
    TRIM(supplier_name) AS supplier_name,
    TRIM(location) AS location
FROM raw_suppliers;

-- Standardising products records without changing raw data
DROP VIEW IF EXISTS clean_products;
CREATE VIEW clean_products AS
SELECT source_row,
    TRIM(product_id) AS product_id,
    TRIM(product_name) AS product_name,
    TRIM(category) AS category,
    TRIM(supplier_id) AS supplier_id,
    TRIM(unit_cost) AS unit_cost,
    TRIM(unit_price) AS unit_price,
    TRIM(reorder_level) AS reorder_level
FROM raw_products;

-- Standardising sales records without changing raw data
DROP VIEW IF EXISTS clean_sales;
CREATE VIEW clean_sales AS
SELECT source_row,
    TRIM(sale_id) AS sale_id,
    CASE WHEN TRIM(sale_date) LIKE '__/__/____' THEN SUBSTR(TRIM(sale_date), 7, 4) || '-' || SUBSTR(TRIM(sale_date), 4, 2) || '-' || SUBSTR(TRIM(sale_date), 1, 2) ELSE TRIM(sale_date) END AS sale_date,
    TRIM(product_id) AS product_id,
    TRIM(quantity) AS quantity,
    TRIM(unit_price) AS unit_price,
    TRIM(amount_paid) AS amount_paid,
    CASE UPPER(TRIM(payment_method)) WHEN 'CASH' THEN 'Cash' WHEN 'CARD' THEN 'Card' WHEN 'EFT' THEN 'EFT' WHEN 'UNPAID' THEN 'Unpaid' ELSE TRIM(payment_method) END AS payment_method
FROM raw_sales;

-- Standardising stock_receipts records without changing raw data
DROP VIEW IF EXISTS clean_stock_receipts;
CREATE VIEW clean_stock_receipts AS
SELECT source_row,
    TRIM(receipt_id) AS receipt_id,
    TRIM(product_id) AS product_id,
    CASE WHEN TRIM(receipt_date) LIKE '__/__/____' THEN SUBSTR(TRIM(receipt_date), 7, 4) || '-' || SUBSTR(TRIM(receipt_date), 4, 2) || '-' || SUBSTR(TRIM(receipt_date), 1, 2) ELSE TRIM(receipt_date) END AS receipt_date,
    TRIM(quantity) AS quantity,
    TRIM(unit_cost) AS unit_cost
FROM raw_stock_receipts;

-- Standardising expenses records without changing raw data
DROP VIEW IF EXISTS clean_expenses;
CREATE VIEW clean_expenses AS
SELECT source_row,
    TRIM(expense_id) AS expense_id,
    CASE WHEN TRIM(expense_date) LIKE '__/__/____' THEN SUBSTR(TRIM(expense_date), 7, 4) || '-' || SUBSTR(TRIM(expense_date), 4, 2) || '-' || SUBSTR(TRIM(expense_date), 1, 2) ELSE TRIM(expense_date) END AS expense_date,
    TRIM(category) AS category,
    TRIM(amount) AS amount
FROM raw_expenses;


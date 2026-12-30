PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

-- Creating the exception log
CREATE TABLE IF NOT EXISTS exception_log (
    source_table TEXT,
    source_row INTEGER,
    record_id TEXT,
    reason TEXT,
    PRIMARY KEY (source_table, source_row)
);

-- Checking suppliers records and recording the first reason for exclusion
INSERT INTO exception_log
SELECT 'suppliers', source_row, supplier_id,
    CASE
        WHEN source_row NOT IN (SELECT MIN(source_row) FROM clean_suppliers GROUP BY supplier_id) THEN 'Duplicate ID'
        WHEN supplier_id IS NULL OR supplier_id = '' THEN 'Missing supplier_id'
        WHEN supplier_name IS NULL OR supplier_name = '' THEN 'Missing supplier_name'
        WHEN location IS NULL OR location = '' THEN 'Missing location'
        ELSE NULL
    END
FROM clean_suppliers
WHERE (source_row NOT IN (SELECT MIN(source_row) FROM clean_suppliers GROUP BY supplier_id)) OR
    (supplier_id IS NULL OR supplier_id = '') OR
    (supplier_name IS NULL OR supplier_name = '') OR
    (location IS NULL OR location = '');

-- Migrating valid suppliers records
INSERT INTO suppliers (supplier_id, supplier_name, location)
SELECT
    supplier_id,
    supplier_name,
    location
FROM clean_suppliers
WHERE source_row NOT IN (
    SELECT source_row
    FROM exception_log
    WHERE source_table = 'suppliers'
);

-- Checking products records and recording the first reason for exclusion
INSERT INTO exception_log
SELECT 'products', source_row, product_id,
    CASE
        WHEN source_row NOT IN (SELECT MIN(source_row) FROM clean_products GROUP BY product_id) THEN 'Duplicate ID'
        WHEN product_id IS NULL OR product_id = '' THEN 'Missing product_id'
        WHEN product_name IS NULL OR product_name = '' THEN 'Missing product_name'
        WHEN category IS NULL OR category = '' THEN 'Missing category'
        WHEN supplier_id IS NULL OR supplier_id = '' THEN 'Missing supplier_id'
        WHEN supplier_id NOT IN (SELECT supplier_id FROM suppliers) THEN 'Unknown supplier'
        WHEN unit_cost IS NULL OR unit_cost = '' THEN 'Missing unit_cost'
        WHEN unit_cost GLOB '*[^0-9.-]*' OR unit_cost NOT GLOB '*[0-9]*' OR unit_cost GLOB '*.*.*' OR SUBSTR(unit_cost, 2) GLOB '*-*' THEN 'Invalid numeric unit_cost'
        WHEN CAST(unit_cost AS REAL) < 0 THEN 'Invalid unit_cost'
        WHEN unit_price IS NULL OR unit_price = '' THEN 'Missing unit_price'
        WHEN unit_price GLOB '*[^0-9.-]*' OR unit_price NOT GLOB '*[0-9]*' OR unit_price GLOB '*.*.*' OR SUBSTR(unit_price, 2) GLOB '*-*' THEN 'Invalid numeric unit_price'
        WHEN CAST(unit_price AS REAL) <= 0 THEN 'Invalid unit_price'
        WHEN reorder_level IS NULL OR reorder_level = '' THEN 'Missing reorder_level'
        WHEN reorder_level GLOB '*[^0-9.-]*' OR reorder_level NOT GLOB '*[0-9]*' OR reorder_level GLOB '*.*.*' OR SUBSTR(reorder_level, 2) GLOB '*-*' THEN 'Invalid numeric reorder_level'
        WHEN reorder_level GLOB '*.*' THEN 'Noninteger reorder_level'
        WHEN CAST(reorder_level AS REAL) < 0 THEN 'Invalid reorder_level'
        ELSE NULL
    END
FROM clean_products
WHERE (source_row NOT IN (SELECT MIN(source_row) FROM clean_products GROUP BY product_id)) OR
    (product_id IS NULL OR product_id = '') OR
    (product_name IS NULL OR product_name = '') OR
    (category IS NULL OR category = '') OR
    (supplier_id IS NULL OR supplier_id = '') OR
    (supplier_id NOT IN (SELECT supplier_id FROM suppliers)) OR
    (unit_cost IS NULL OR unit_cost = '') OR
    (unit_cost GLOB '*[^0-9.-]*' OR unit_cost NOT GLOB '*[0-9]*' OR unit_cost GLOB '*.*.*' OR SUBSTR(unit_cost, 2) GLOB '*-*') OR
    (CAST(unit_cost AS REAL) < 0) OR
    (unit_price IS NULL OR unit_price = '') OR
    (unit_price GLOB '*[^0-9.-]*' OR unit_price NOT GLOB '*[0-9]*' OR unit_price GLOB '*.*.*' OR SUBSTR(unit_price, 2) GLOB '*-*') OR
    (CAST(unit_price AS REAL) <= 0) OR
    (reorder_level IS NULL OR reorder_level = '') OR
    (reorder_level GLOB '*[^0-9.-]*' OR reorder_level NOT GLOB '*[0-9]*' OR reorder_level GLOB '*.*.*' OR SUBSTR(reorder_level, 2) GLOB '*-*') OR
    (reorder_level GLOB '*.*') OR
    (CAST(reorder_level AS REAL) < 0);

-- Migrating valid products records
INSERT INTO products (product_id, product_name, category, supplier_id, unit_cost, unit_price, reorder_level)
SELECT
    product_id,
    product_name,
    category,
    supplier_id,
    CAST(unit_cost AS REAL),
    CAST(unit_price AS REAL),
    CAST(reorder_level AS INTEGER)
FROM clean_products
WHERE source_row NOT IN (
    SELECT source_row
    FROM exception_log
    WHERE source_table = 'products'
);

-- Checking sales records and recording the first reason for exclusion
INSERT INTO exception_log
SELECT 'sales', source_row, sale_id,
    CASE
        WHEN source_row NOT IN (SELECT MIN(source_row) FROM clean_sales GROUP BY sale_id) THEN 'Duplicate ID'
        WHEN sale_id IS NULL OR sale_id = '' THEN 'Missing sale_id'
        WHEN sale_date IS NULL OR sale_date = '' THEN 'Missing sale_date'
        WHEN date(sale_date, '+0 days') IS NULL OR date(sale_date, '+0 days') <> sale_date THEN 'Invalid date'
        WHEN product_id IS NULL OR product_id = '' THEN 'Missing product_id'
        WHEN product_id NOT IN (SELECT product_id FROM products) THEN 'Unknown product'
        WHEN quantity IS NULL OR quantity = '' THEN 'Missing quantity'
        WHEN quantity GLOB '*[^0-9.-]*' OR quantity NOT GLOB '*[0-9]*' OR quantity GLOB '*.*.*' OR SUBSTR(quantity, 2) GLOB '*-*' THEN 'Invalid numeric quantity'
        WHEN quantity GLOB '*.*' THEN 'Noninteger quantity'
        WHEN CAST(quantity AS REAL) <= 0 THEN 'Invalid quantity'
        WHEN unit_price IS NULL OR unit_price = '' THEN 'Missing unit_price'
        WHEN unit_price GLOB '*[^0-9.-]*' OR unit_price NOT GLOB '*[0-9]*' OR unit_price GLOB '*.*.*' OR SUBSTR(unit_price, 2) GLOB '*-*' THEN 'Invalid numeric unit_price'
        WHEN CAST(unit_price AS REAL) <= 0 THEN 'Invalid unit_price'
        WHEN amount_paid IS NULL OR amount_paid = '' THEN 'Missing amount_paid'
        WHEN amount_paid GLOB '*[^0-9.-]*' OR amount_paid NOT GLOB '*[0-9]*' OR amount_paid GLOB '*.*.*' OR SUBSTR(amount_paid, 2) GLOB '*-*' THEN 'Invalid numeric amount_paid'
        WHEN CAST(amount_paid AS REAL) < 0 THEN 'Invalid amount_paid'
        WHEN payment_method IS NULL OR payment_method = '' THEN 'Missing payment_method'
        WHEN payment_method NOT IN ('Cash', 'Card', 'EFT', 'Unpaid') THEN 'Invalid payment method'
        WHEN CAST(amount_paid AS REAL) > CAST(quantity AS INTEGER) * CAST(unit_price AS REAL) THEN 'Payment exceeds invoice'
        WHEN payment_method = 'Unpaid' AND CAST(amount_paid AS REAL) <> 0 THEN 'Unpaid sale has payment'
        ELSE NULL
    END
FROM clean_sales
WHERE (source_row NOT IN (SELECT MIN(source_row) FROM clean_sales GROUP BY sale_id)) OR
    (sale_id IS NULL OR sale_id = '') OR
    (sale_date IS NULL OR sale_date = '') OR
    (date(sale_date, '+0 days') IS NULL OR date(sale_date, '+0 days') <> sale_date) OR
    (product_id IS NULL OR product_id = '') OR
    (product_id NOT IN (SELECT product_id FROM products)) OR
    (quantity IS NULL OR quantity = '') OR
    (quantity GLOB '*[^0-9.-]*' OR quantity NOT GLOB '*[0-9]*' OR quantity GLOB '*.*.*' OR SUBSTR(quantity, 2) GLOB '*-*') OR
    (quantity GLOB '*.*') OR
    (CAST(quantity AS REAL) <= 0) OR
    (unit_price IS NULL OR unit_price = '') OR
    (unit_price GLOB '*[^0-9.-]*' OR unit_price NOT GLOB '*[0-9]*' OR unit_price GLOB '*.*.*' OR SUBSTR(unit_price, 2) GLOB '*-*') OR
    (CAST(unit_price AS REAL) <= 0) OR
    (amount_paid IS NULL OR amount_paid = '') OR
    (amount_paid GLOB '*[^0-9.-]*' OR amount_paid NOT GLOB '*[0-9]*' OR amount_paid GLOB '*.*.*' OR SUBSTR(amount_paid, 2) GLOB '*-*') OR
    (CAST(amount_paid AS REAL) < 0) OR
    (payment_method IS NULL OR payment_method = '') OR
    (payment_method NOT IN ('Cash', 'Card', 'EFT', 'Unpaid')) OR
    (CAST(amount_paid AS REAL) > CAST(quantity AS INTEGER) * CAST(unit_price AS REAL)) OR
    (payment_method = 'Unpaid' AND CAST(amount_paid AS REAL) <> 0);

-- Migrating valid sales records
INSERT INTO sales (sale_id, sale_date, product_id, quantity, unit_price, amount_paid, payment_method)
SELECT
    sale_id,
    sale_date,
    product_id,
    CAST(quantity AS INTEGER),
    CAST(unit_price AS REAL),
    CAST(amount_paid AS REAL),
    payment_method
FROM clean_sales
WHERE source_row NOT IN (
    SELECT source_row
    FROM exception_log
    WHERE source_table = 'sales'
);

-- Checking stock_receipts records and recording the first reason for exclusion
INSERT INTO exception_log
SELECT 'stock_receipts', source_row, receipt_id,
    CASE
        WHEN source_row NOT IN (SELECT MIN(source_row) FROM clean_stock_receipts GROUP BY receipt_id) THEN 'Duplicate ID'
        WHEN receipt_id IS NULL OR receipt_id = '' THEN 'Missing receipt_id'
        WHEN product_id IS NULL OR product_id = '' THEN 'Missing product_id'
        WHEN product_id NOT IN (SELECT product_id FROM products) THEN 'Unknown product'
        WHEN receipt_date IS NULL OR receipt_date = '' THEN 'Missing receipt_date'
        WHEN date(receipt_date, '+0 days') IS NULL OR date(receipt_date, '+0 days') <> receipt_date THEN 'Invalid date'
        WHEN quantity IS NULL OR quantity = '' THEN 'Missing quantity'
        WHEN quantity GLOB '*[^0-9.-]*' OR quantity NOT GLOB '*[0-9]*' OR quantity GLOB '*.*.*' OR SUBSTR(quantity, 2) GLOB '*-*' THEN 'Invalid numeric quantity'
        WHEN quantity GLOB '*.*' THEN 'Noninteger quantity'
        WHEN CAST(quantity AS REAL) <= 0 THEN 'Invalid quantity'
        WHEN unit_cost IS NULL OR unit_cost = '' THEN 'Missing unit_cost'
        WHEN unit_cost GLOB '*[^0-9.-]*' OR unit_cost NOT GLOB '*[0-9]*' OR unit_cost GLOB '*.*.*' OR SUBSTR(unit_cost, 2) GLOB '*-*' THEN 'Invalid numeric unit_cost'
        WHEN CAST(unit_cost AS REAL) < 0 THEN 'Invalid unit_cost'
        ELSE NULL
    END
FROM clean_stock_receipts
WHERE (source_row NOT IN (SELECT MIN(source_row) FROM clean_stock_receipts GROUP BY receipt_id)) OR
    (receipt_id IS NULL OR receipt_id = '') OR
    (product_id IS NULL OR product_id = '') OR
    (product_id NOT IN (SELECT product_id FROM products)) OR
    (receipt_date IS NULL OR receipt_date = '') OR
    (date(receipt_date, '+0 days') IS NULL OR date(receipt_date, '+0 days') <> receipt_date) OR
    (quantity IS NULL OR quantity = '') OR
    (quantity GLOB '*[^0-9.-]*' OR quantity NOT GLOB '*[0-9]*' OR quantity GLOB '*.*.*' OR SUBSTR(quantity, 2) GLOB '*-*') OR
    (quantity GLOB '*.*') OR
    (CAST(quantity AS REAL) <= 0) OR
    (unit_cost IS NULL OR unit_cost = '') OR
    (unit_cost GLOB '*[^0-9.-]*' OR unit_cost NOT GLOB '*[0-9]*' OR unit_cost GLOB '*.*.*' OR SUBSTR(unit_cost, 2) GLOB '*-*') OR
    (CAST(unit_cost AS REAL) < 0);

-- Migrating valid stock_receipts records
INSERT INTO stock_receipts (receipt_id, product_id, receipt_date, quantity, unit_cost)
SELECT
    receipt_id,
    product_id,
    receipt_date,
    CAST(quantity AS INTEGER),
    CAST(unit_cost AS REAL)
FROM clean_stock_receipts
WHERE source_row NOT IN (
    SELECT source_row
    FROM exception_log
    WHERE source_table = 'stock_receipts'
);

-- Checking expenses records and recording the first reason for exclusion
INSERT INTO exception_log
SELECT 'expenses', source_row, expense_id,
    CASE
        WHEN source_row NOT IN (SELECT MIN(source_row) FROM clean_expenses GROUP BY expense_id) THEN 'Duplicate ID'
        WHEN expense_id IS NULL OR expense_id = '' THEN 'Missing expense_id'
        WHEN expense_date IS NULL OR expense_date = '' THEN 'Missing expense_date'
        WHEN date(expense_date, '+0 days') IS NULL OR date(expense_date, '+0 days') <> expense_date THEN 'Invalid date'
        WHEN category IS NULL OR category = '' THEN 'Missing category'
        WHEN amount IS NULL OR amount = '' THEN 'Missing amount'
        WHEN amount GLOB '*[^0-9.-]*' OR amount NOT GLOB '*[0-9]*' OR amount GLOB '*.*.*' OR SUBSTR(amount, 2) GLOB '*-*' THEN 'Invalid numeric amount'
        WHEN CAST(amount AS REAL) <= 0 THEN 'Invalid amount'
        WHEN category NOT IN ('Rent','Utilities','Transport','Marketing','Salaries') THEN 'Invalid expense category'
        ELSE NULL
    END
FROM clean_expenses
WHERE (source_row NOT IN (SELECT MIN(source_row) FROM clean_expenses GROUP BY expense_id)) OR
    (expense_id IS NULL OR expense_id = '') OR
    (expense_date IS NULL OR expense_date = '') OR
    (date(expense_date, '+0 days') IS NULL OR date(expense_date, '+0 days') <> expense_date) OR
    (category IS NULL OR category = '') OR
    (amount IS NULL OR amount = '') OR
    (amount GLOB '*[^0-9.-]*' OR amount NOT GLOB '*[0-9]*' OR amount GLOB '*.*.*' OR SUBSTR(amount, 2) GLOB '*-*') OR
    (CAST(amount AS REAL) <= 0) OR
    (category NOT IN ('Rent','Utilities','Transport','Marketing','Salaries'));

-- Migrating valid expenses records
INSERT INTO expenses (expense_id, expense_date, category, amount)
SELECT
    expense_id,
    expense_date,
    category,
    CAST(amount AS REAL)
FROM clean_expenses
WHERE source_row NOT IN (
    SELECT source_row
    FROM exception_log
    WHERE source_table = 'expenses'
);

COMMIT;

-- Checking foreign key integrity
PRAGMA foreign_key_check;

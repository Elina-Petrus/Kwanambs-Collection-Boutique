-- Enabling foreign key enforcement
PRAGMA foreign_keys = ON;

-- Checking the current number of sales
SELECT COUNT(*)
FROM sales;

-- V01: Checking uniqueness with an existing invoice ID
INSERT INTO sales (
    sale_id, sale_date, product_id, quantity,
    unit_price, amount_paid, payment_method
)
VALUES ('INV0043', '2026-07-10', 'P001', 1, 190, 190, 'Cash');

-- V02: Checking a missing required sale date
INSERT INTO sales (
    sale_id, sale_date, product_id, quantity,
    unit_price, amount_paid, payment_method
)
VALUES ('QA_V02', NULL, 'P001', 1, 190, 190, 'Cash');

-- V03: Checking a nonpositive quantity
INSERT INTO sales (
    sale_id, sale_date, product_id, quantity,
    unit_price, amount_paid, payment_method
)
VALUES ('QA_V03', '2026-07-10', 'P001', 0, 190, 0, 'Unpaid');

-- V04: Checking referential integrity with an unknown product
INSERT INTO sales (
    sale_id, sale_date, product_id, quantity,
    unit_price, amount_paid, payment_method
)
VALUES ('QA_V04', '2026-07-10', 'P999', 1, 190, 190, 'Cash');

-- V05: Checking payment against the invoice amount
INSERT INTO sales (
    sale_id, sale_date, product_id, quantity,
    unit_price, amount_paid, payment_method
)
VALUES ('QA_V05', '2026-07-10', 'P001', 1, 190, 200, 'Cash');

-- V06: Checking the allowed payment methods
INSERT INTO sales (
    sale_id, sale_date, product_id, quantity,
    unit_price, amount_paid, payment_method
)
VALUES ('QA_V06', '2026-07-10', 'P001', 1, 190, 190, 'Crypto');

-- V07: Checking an impossible calendar date
INSERT INTO sales (
    sale_id, sale_date, product_id, quantity,
    unit_price, amount_paid, payment_method
)
VALUES ('QA_V07', '2026-02-30', 'P001', 1, 190, 190, 'Cash');

-- V08: Checking that expenses use an approved category
INSERT INTO expenses (
    expense_id, expense_date, category, amount
)
VALUES ('QA_V08', '2026-07-10', 'Unknown', 100);

-- Checking that none of the invalid test records were added
SELECT COUNT(*)
FROM sales
WHERE sale_id GLOB 'QA_*';

-- Checking that no invalid expense test record was added
SELECT COUNT(*)
FROM expenses
WHERE expense_id GLOB 'QA_*';

-- Checking the original invoice was preserved
SELECT *
FROM sales
WHERE sale_id = 'INV0043';

-- Checking database integrity after the tests
PRAGMA foreign_key_check;

-- Checking SQLite database integrity
PRAGMA integrity_check;

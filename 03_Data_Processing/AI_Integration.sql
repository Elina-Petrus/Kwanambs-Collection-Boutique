-- Independently written SQL script for integrating human-verified AI receipt data.
-- Assigning internal expense IDs and linking original receipt references
-- to the corresponding expense records.


-- Enabling foreign key enforcement
PRAGMA foreign_keys = ON;

-- Creating the link between receipt references and expense IDs
CREATE TABLE IF NOT EXISTS ai_receipt_register (
    receipt_ref TEXT PRIMARY KEY NOT NULL,
    expense_id TEXT UNIQUE NOT NULL REFERENCES expenses(expense_id)
);

-- Starting the integration transaction
BEGIN TRANSACTION;

-- Migrating the checked receipt records with internal expense IDs
INSERT INTO expenses (expense_id, expense_date, category, amount)
VALUES
    ('E0073', '2026-07-03', 'Transport', 450.00),
    ('E0074', '2026-07-05', 'Utilities', 1200.00),
    ('E0075', '2026-07-08', 'Marketing', 700.00);

-- Recording the receipt references for traceability
INSERT INTO ai_receipt_register (receipt_ref, expense_id)
VALUES
    ('REF-101', 'E0073'),
    ('REF-102', 'E0074'),
    ('REF-103', 'E0075');

-- Saving the integrated records
COMMIT;

-- Checking the integrated expenses against their receipt references
SELECT
    ai_receipt_register.receipt_ref,
    expenses.expense_id,
    expense_date,
    category,
    amount
FROM ai_receipt_register
JOIN expenses ON ai_receipt_register.expense_id = expenses.expense_id
ORDER BY expenses.expense_id;

-- Checking the database integrity
PRAGMA foreign_key_check;
PRAGMA integrity_check;

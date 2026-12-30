-- Enabling foreign key enforcement
PRAGMA foreign_keys = ON;

-- Creating the suppliers table
CREATE TABLE IF NOT EXISTS suppliers (
    supplier_id TEXT PRIMARY KEY NOT NULL,
    supplier_name TEXT NOT NULL,
    location TEXT NOT NULL
);

-- Creating the products table
CREATE TABLE IF NOT EXISTS products (
    product_id TEXT PRIMARY KEY NOT NULL,
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    supplier_id TEXT NOT NULL REFERENCES suppliers(supplier_id),
    unit_cost REAL NOT NULL CHECK (unit_cost >= 0),
    unit_price REAL NOT NULL CHECK (unit_price > 0),
    reorder_level INTEGER NOT NULL CHECK (reorder_level >= 0)
);

-- Creating the sales table
CREATE TABLE IF NOT EXISTS sales (
    sale_id TEXT PRIMARY KEY NOT NULL,
    sale_date TEXT NOT NULL CHECK (date(sale_date, '+0 days') IS NOT NULL AND date(sale_date, '+0 days') = sale_date),
    product_id TEXT NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price REAL NOT NULL CHECK (unit_price > 0),
    amount_paid REAL NOT NULL CHECK (amount_paid >= 0 AND amount_paid <= quantity * unit_price),
    payment_method TEXT NOT NULL CHECK (payment_method IN ('Cash', 'Card', 'EFT', 'Unpaid'))
);

-- Creating the stock receipts table
CREATE TABLE IF NOT EXISTS stock_receipts (
    receipt_id TEXT PRIMARY KEY NOT NULL,
    product_id TEXT NOT NULL REFERENCES products(product_id),
    receipt_date TEXT NOT NULL CHECK (date(receipt_date, '+0 days') IS NOT NULL AND date(receipt_date, '+0 days') = receipt_date),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_cost REAL NOT NULL CHECK (unit_cost >= 0)
);

-- Creating the expenses table
CREATE TABLE IF NOT EXISTS expenses (
    expense_id TEXT PRIMARY KEY NOT NULL,
    expense_date TEXT NOT NULL CHECK (date(expense_date, '+0 days') IS NOT NULL AND date(expense_date, '+0 days') = expense_date),
    category TEXT NOT NULL CHECK (category IN ('Rent', 'Utilities', 'Transport', 'Marketing', 'Salaries')),
    amount REAL NOT NULL CHECK (amount > 0)
);

-- Checking foreign key enforcement
PRAGMA foreign_keys;

-- Checking for foreign key violations
PRAGMA foreign_key_check;

-- Checking database integrity
PRAGMA integrity_check;

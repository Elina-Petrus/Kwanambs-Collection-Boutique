-- Kwanambs Collection Boutique
-- Creating raw staging tables and retaining source values as text
-- WARNING: Running this script replaces existing staging tables.

-- Creating the staging table for sales.
DROP TABLE IF EXISTS raw_sales;
CREATE TABLE raw_sales (
    source_row INTEGER PRIMARY KEY,
    sale_id TEXT,
    sale_date TEXT,
    product_id TEXT,
    quantity TEXT,
    unit_price TEXT,
    amount_paid TEXT,
    payment_method TEXT
);

-- Creating the staging table for suppliers.
DROP TABLE IF EXISTS raw_suppliers;
CREATE TABLE raw_suppliers (
    source_row INTEGER PRIMARY KEY,
    supplier_id TEXT,
    supplier_name TEXT,
    location TEXT
);

-- Creating the staging table for products.
DROP TABLE IF EXISTS raw_products;
CREATE TABLE raw_products (
    source_row INTEGER PRIMARY KEY,
    product_id TEXT,
    product_name TEXT,
    category TEXT,
    supplier_id TEXT,
    unit_cost TEXT,
    unit_price TEXT,
    reorder_level TEXT
);

-- Creating the staging table for stock receipts.
DROP TABLE IF EXISTS raw_stock_receipts;
CREATE TABLE raw_stock_receipts (
    source_row INTEGER PRIMARY KEY,
    receipt_id TEXT,
    product_id TEXT,
    receipt_date TEXT,
    quantity TEXT,
    unit_cost TEXT
);

-- Creating the staging table for expenses.
DROP TABLE IF EXISTS raw_expenses;
CREATE TABLE raw_expenses (
    source_row INTEGER PRIMARY KEY,
    expense_id TEXT,
    expense_date TEXT,
    category TEXT,
    amount TEXT
);

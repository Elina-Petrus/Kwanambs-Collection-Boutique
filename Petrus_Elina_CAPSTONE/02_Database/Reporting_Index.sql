-- Creating the index used for date range reporting
CREATE INDEX IF NOT EXISTS idx_sales_date
ON sales (sale_date);

-- Checking the indexed column
PRAGMA index_info(idx_sales_date);

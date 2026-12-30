-- Removing the reporting index on a safe copy for the comparison
DROP INDEX IF EXISTS idx_sales_date;

-- Checking the query execution plan before creating the index
EXPLAIN QUERY PLAN
SELECT COUNT(*), SUM(quantity * unit_price)
FROM sales
WHERE sale_date >= '2026-03-01'
  AND sale_date < '2026-04-01';

-- Calculating March sales before indexing
SELECT COUNT(*), SUM(quantity * unit_price)
FROM sales
WHERE sale_date >= '2026-03-01'
  AND sale_date < '2026-04-01';

-- Creating an index for date range reporting
CREATE INDEX IF NOT EXISTS idx_sales_date
ON sales (sale_date);

-- Checking the query execution plan after creating the index
EXPLAIN QUERY PLAN
SELECT COUNT(*), SUM(quantity * unit_price)
FROM sales
WHERE sale_date >= '2026-03-01'
  AND sale_date < '2026-04-01';

-- Calculating March sales after indexing
SELECT COUNT(*), SUM(quantity * unit_price)
FROM sales
WHERE sale_date >= '2026-03-01'
  AND sale_date < '2026-04-01';

-- Checking the indexed columns
PRAGMA index_info(idx_sales_date);

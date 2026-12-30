-- Reconciling the initial migration before additional batches or AI integration
-- For the main database after AI integration, see the AI reconciliation script

-- Reconciling suppliers records
SELECT 'suppliers',
    (SELECT COUNT(*) FROM raw_suppliers),
    (SELECT COUNT(*) FROM suppliers),
    (SELECT COUNT(*) FROM exception_log WHERE source_table = 'suppliers' AND reason = 'Duplicate ID'),
    (SELECT COUNT(*) FROM exception_log WHERE source_table = 'suppliers' AND reason <> 'Duplicate ID');

-- Reconciling products records
SELECT 'products',
    (SELECT COUNT(*) FROM raw_products),
    (SELECT COUNT(*) FROM products),
    (SELECT COUNT(*) FROM exception_log WHERE source_table = 'products' AND reason = 'Duplicate ID'),
    (SELECT COUNT(*) FROM exception_log WHERE source_table = 'products' AND reason <> 'Duplicate ID');

-- Reconciling sales records
SELECT 'sales',
    (SELECT COUNT(*) FROM raw_sales),
    (SELECT COUNT(*) FROM sales),
    (SELECT COUNT(*) FROM exception_log WHERE source_table = 'sales' AND reason = 'Duplicate ID'),
    (SELECT COUNT(*) FROM exception_log WHERE source_table = 'sales' AND reason <> 'Duplicate ID');

-- Reconciling stock_receipts records
SELECT 'stock_receipts',
    (SELECT COUNT(*) FROM raw_stock_receipts),
    (SELECT COUNT(*) FROM stock_receipts),
    (SELECT COUNT(*) FROM exception_log WHERE source_table = 'stock_receipts' AND reason = 'Duplicate ID'),
    (SELECT COUNT(*) FROM exception_log WHERE source_table = 'stock_receipts' AND reason <> 'Duplicate ID');

-- Reconciling expenses records
SELECT 'expenses',
    (SELECT COUNT(*) FROM raw_expenses),
    (SELECT COUNT(*) FROM expenses),
    (SELECT COUNT(*) FROM exception_log WHERE source_table = 'expenses' AND reason = 'Duplicate ID'),
    (SELECT COUNT(*) FROM exception_log WHERE source_table = 'expenses' AND reason <> 'Duplicate ID');


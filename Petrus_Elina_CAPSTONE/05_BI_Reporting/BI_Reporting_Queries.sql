-- Preparing the monthly financial data for January to July 2026
WITH reporting_months (month) AS (
    VALUES
        ('2026-01'), ('2026-02'), ('2026-03'), ('2026-04'),
        ('2026-05'), ('2026-06'), ('2026-07')
),
monthly_sales AS (
    SELECT
        SUBSTR(sales.sale_date, 1, 7) AS month,
        COUNT(*) AS invoice_count,
        SUM(sales.quantity * sales.unit_price) AS revenue,
        SUM(sales.quantity * products.unit_cost) AS direct_costs,
        SUM(sales.amount_paid) AS payments_received,
        SUM(sales.quantity * sales.unit_price - sales.amount_paid) AS outstanding
    FROM sales
    JOIN products
        ON sales.product_id = products.product_id
    WHERE sale_date >= '2026-01-01'
      AND sale_date < '2026-08-01'
    GROUP BY SUBSTR(sales.sale_date, 1, 7)
),
monthly_expenses AS (
    SELECT
        SUBSTR(expense_date, 1, 7) AS month,
        SUM(amount) AS operating_expenses
    FROM expenses
    WHERE expense_date >= '2026-01-01'
      AND expense_date < '2026-08-01'
    GROUP BY SUBSTR(expense_date, 1, 7)
)
SELECT
    reporting_months.month,
    COALESCE(invoice_count, 0) AS invoice_count,
    ROUND(COALESCE(revenue, 0), 2) AS revenue,
    ROUND(COALESCE(direct_costs, 0), 2) AS direct_costs,
    ROUND(COALESCE(operating_expenses, 0), 2) AS operating_expenses,
    ROUND(COALESCE(payments_received, 0), 2) AS payments_received,
    ROUND(COALESCE(outstanding, 0), 2) AS outstanding
FROM reporting_months
LEFT JOIN monthly_sales
    ON reporting_months.month = monthly_sales.month
LEFT JOIN monthly_expenses
    ON reporting_months.month = monthly_expenses.month
ORDER BY reporting_months.month;

-- Preparing product performance and recorded closing stock
WITH product_sales AS (
    SELECT
        product_id,
        SUM(quantity) AS units_sold,
        SUM(quantity * unit_price) AS revenue
    FROM sales
    WHERE sale_date >= '2026-01-01'
      AND sale_date < '2026-08-01'
    GROUP BY product_id
),
product_receipts AS (
    SELECT
        product_id,
        SUM(quantity) AS units_received
    FROM stock_receipts
    WHERE receipt_date < '2026-08-01'
    GROUP BY product_id
)
SELECT
    products.product_id,
    products.product_name,
    products.category,
    COALESCE(units_received, 0) AS units_received,
    COALESCE(units_sold, 0) AS units_sold,
    ROUND(COALESCE(revenue, 0), 2) AS revenue,
    products.reorder_level
FROM products
LEFT JOIN product_sales
    ON products.product_id = product_sales.product_id
LEFT JOIN product_receipts
    ON products.product_id = product_receipts.product_id
ORDER BY revenue DESC, products.product_id;

-- BR01: Calculating monthly sales revenue
SELECT
    SUBSTR(sale_date, 1, 7) AS month,
    ROUND(SUM(quantity * unit_price), 2) AS revenue
FROM sales
GROUP BY SUBSTR(sale_date, 1, 7)
ORDER BY month;

-- BR02: Calculating monthly direct costs and operating expenses
WITH direct_costs AS (
    SELECT SUBSTR(sale_date, 1, 7) AS month,
           SUM(sales.quantity * products.unit_cost) AS cost_of_goods_sold
    FROM sales
    JOIN products ON sales.product_id = products.product_id
    GROUP BY SUBSTR(sale_date, 1, 7)
), operating_expenses AS (
    SELECT SUBSTR(expense_date, 1, 7) AS month,
           SUM(amount) AS expenses
    FROM expenses
    GROUP BY SUBSTR(expense_date, 1, 7)
), months AS (
    SELECT month FROM direct_costs
    UNION
    SELECT month FROM operating_expenses
)
SELECT months.month,
       ROUND(COALESCE(cost_of_goods_sold, 0), 2) AS direct_costs,
       ROUND(COALESCE(expenses, 0), 2) AS operating_expenses
FROM months
LEFT JOIN direct_costs ON months.month = direct_costs.month
LEFT JOIN operating_expenses ON months.month = operating_expenses.month
ORDER BY months.month;

-- BR03: Calculating monthly profitability
WITH monthly_sales AS (
    SELECT SUBSTR(sale_date, 1, 7) AS month,
           SUM(sales.quantity * sales.unit_price) AS revenue,
           SUM(sales.quantity * products.unit_cost) AS direct_costs
    FROM sales
    JOIN products ON sales.product_id = products.product_id
    GROUP BY SUBSTR(sale_date, 1, 7)
), monthly_expenses AS (
    SELECT SUBSTR(expense_date, 1, 7) AS month,
           SUM(amount) AS operating_expenses
    FROM expenses
    GROUP BY SUBSTR(expense_date, 1, 7)
), months AS (
    SELECT month FROM monthly_sales
    UNION
    SELECT month FROM monthly_expenses
), financials AS (
    SELECT months.month,
           COALESCE(revenue, 0) AS revenue,
           COALESCE(direct_costs, 0) AS direct_costs,
           COALESCE(operating_expenses, 0) AS operating_expenses
    FROM months
    LEFT JOIN monthly_sales ON months.month = monthly_sales.month
    LEFT JOIN monthly_expenses ON months.month = monthly_expenses.month
)
SELECT month,
       ROUND(revenue, 2) AS revenue,
       ROUND(direct_costs, 2) AS direct_costs,
       ROUND(operating_expenses, 2) AS operating_expenses,
       ROUND(revenue - direct_costs, 2) AS gross_profit,
       ROUND(revenue - direct_costs - operating_expenses, 2) AS operating_profit,
       ROUND(100.0 * (revenue - direct_costs - operating_expenses) / NULLIF(revenue, 0), 2) AS operating_margin_pct
FROM financials
ORDER BY month;

-- BR04: Summarising outstanding invoice balances by sale month
SELECT SUBSTR(sale_date, 1, 7) AS month,
       COUNT(*) AS outstanding_invoices,
       ROUND(SUM(quantity * unit_price - amount_paid), 2) AS outstanding_balance
FROM sales
WHERE amount_paid < quantity * unit_price
GROUP BY SUBSTR(sale_date, 1, 7)
ORDER BY month;

-- BR04: Identifying invoices with above-average outstanding balances
SELECT sale_id, sale_date,
       ROUND(quantity * unit_price - amount_paid, 2) AS outstanding_balance
FROM sales
WHERE quantity * unit_price - amount_paid > (
    SELECT AVG(quantity * unit_price - amount_paid)
    FROM sales
    WHERE amount_paid < quantity * unit_price
)
ORDER BY outstanding_balance DESC, sale_id;

-- BR05: Ranking products by revenue and units sold
WITH product_sales AS (
    SELECT products.product_id, products.product_name,
           COALESCE(SUM(sales.quantity), 0) AS units_sold,
           ROUND(COALESCE(SUM(sales.quantity * sales.unit_price), 0), 2) AS revenue
    FROM products
    LEFT JOIN sales ON products.product_id = sales.product_id
    GROUP BY products.product_id, products.product_name
)
SELECT product_id, product_name, units_sold, revenue,
       DENSE_RANK() OVER (ORDER BY revenue DESC) AS revenue_rank,
       DENSE_RANK() OVER (ORDER BY units_sold DESC) AS quantity_rank
FROM product_sales
ORDER BY revenue_rank, product_id;

-- BR06: Identifying products requiring restocking
WITH received AS (
    SELECT product_id, SUM(quantity) AS units_received
    FROM stock_receipts
    GROUP BY product_id
), sold AS (
    SELECT product_id, SUM(quantity) AS units_sold
    FROM sales
    GROUP BY product_id
), balances AS (
    SELECT products.product_id, products.product_name, reorder_level,
           COALESCE(units_received, 0) AS units_received,
           COALESCE(units_sold, 0) AS units_sold,
           COALESCE(units_received, 0) - COALESCE(units_sold, 0) AS stock_balance
    FROM products
    LEFT JOIN received ON products.product_id = received.product_id
    LEFT JOIN sold ON products.product_id = sold.product_id
)
SELECT product_id, product_name, units_received, units_sold, stock_balance, reorder_level,
       CASE
           WHEN stock_balance < 0 THEN 'Investigate negative stock'
           WHEN stock_balance <= reorder_level THEN 'Reorder'
           ELSE 'Sufficient'
       END AS stock_status
FROM balances
ORDER BY stock_balance, product_id;

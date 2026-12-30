-- Combining stock receipts and sales as daily stock movements
WITH movements AS (
    SELECT
        product_id,
        receipt_date AS movement_date,
        quantity AS stock_change
    FROM stock_receipts

    UNION ALL

    SELECT
        product_id,
        sale_date AS movement_date,
        -quantity AS stock_change
    FROM sales
),
daily_movements AS (
    SELECT
        product_id,
        movement_date,
        SUM(stock_change) AS net_movement
    FROM movements
    GROUP BY product_id, movement_date
),
daily_balances AS (
    SELECT
        product_id,
        movement_date,
        net_movement,
        SUM(net_movement) OVER (
            PARTITION BY product_id
            ORDER BY movement_date
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS stock_balance
    FROM daily_movements
)

-- Identifying negative stock balances at the end of a transaction day
SELECT
    daily_balances.product_id,
    products.product_name,
    movement_date,
    net_movement,
    stock_balance
FROM daily_balances
JOIN products
    ON daily_balances.product_id = products.product_id
WHERE stock_balance < 0
ORDER BY daily_balances.product_id, movement_date;

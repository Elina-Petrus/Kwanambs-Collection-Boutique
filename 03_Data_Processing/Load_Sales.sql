-- Loading sales from the imported CSV table
INSERT INTO raw_sales (
    sale_id, sale_date, product_id, quantity, unit_price, amount_paid, payment_method
)
SELECT sale_id, sale_date, product_id, quantity, unit_price, amount_paid, payment_method
FROM sales_import
ORDER BY rowid;

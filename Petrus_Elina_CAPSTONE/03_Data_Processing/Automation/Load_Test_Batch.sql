-- Clearing only the separate batch staging table
DELETE FROM batch_sales;

-- Loading the 12 records from New_Sales.csv
INSERT INTO batch_sales (
    source_row, sale_id, sale_date, product_id, quantity,
    unit_price, amount_paid, payment_method
)
VALUES
    (1, 'INV0711', '2026-07-01', 'P001', '2', '190', '380', 'Cash'),
    (2, 'INV0712', '02/07/2026', 'P003', '1', '390', '195', ' card '),
    (3, 'INV0713', '2026-07-03', 'P005', '3', '230', '0', 'Unpaid'),
    (4, 'INV0714', '2026-07-04', 'P006', '1', '110', '110', 'EFT'),
    (5, 'INV0715', '2026-07-05', 'P008', '2', '350', '700', 'Card'),
    (6, 'INV0715', '2026-07-05', 'P008', '2', '350', '700', 'Card'),
    (7, 'INV0043', '2026-01-01', 'P009', '1', '180', '180', 'EFT'),
    (8, 'INV0716', '2026-07-06', 'P999', '1', '190', '190', 'Cash'),
    (9, 'INV0717', '2026-07-07', 'P001', '-2', '190', '0', 'Unpaid'),
    (10, 'INV0718', '', 'P002', '1', '340', '340', 'Card'),
    (11, 'INV0719', '2026-07-08', 'P003', '1', '390', '500', 'EFT'),
    (12, 'INV0720', '2026-07-09', 'P004', '1', '210', '210', 'Crypto');

-- Checking the number of staged records
SELECT COUNT(*)
FROM batch_sales;

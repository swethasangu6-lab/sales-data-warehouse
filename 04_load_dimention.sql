INSERT INTO dw.dim_customer (customer_name, state)
SELECT DISTINCT customer_name, state
FROM oltp.sales;

INSERT INTO dw.dim_product (product, unit_price)
SELECT DISTINCT product, unit_price
FROM oltp.sales;

INSERT INTO dw.dim_date (sale_date)
SELECT DISTINCT sale_date
FROM oltp.sales;

INSERT INTO dw.dim_channel (sales_channel)
SELECT DISTINCT sales_channel
FROM oltp.sales;
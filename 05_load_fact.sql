INSERT INTO dw.fact_sales
(order_id, customer_id, product_id, date_id, channel_id, unit_sold, total_sale)

SELECT
    s.order_id,
    c.customer_id,
    p.product_id,
    d.date_id,
    ch.channel_id,
    s.unit_sold,
    s.total_sale

FROM oltp.sales s
JOIN dw.dim_customer c
    ON s.customer_name = c.customer_name
JOIN dw.dim_product p
    ON s.product = p.product
JOIN dw.dim_date d
    ON s.sale_date = d.sale_date
JOIN dw.dim_channel ch
    ON s.sales_channel = ch.sales_channel;

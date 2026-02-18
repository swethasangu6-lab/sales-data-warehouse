CREATE TABLE dw.dim_customer (
    customer_id SERIAL PRIMARY KEY,
    customer_name varchar(20),
    state varchar(20)
);

CREATE TABLE dw.dim_product (
    product_id SERIAL PRIMARY KEY,
    product varchar(20),
    unit_price decimal(10,2)
);

CREATE TABLE dw.dim_date (
    date_id SERIAL PRIMARY KEY,
    sale_date date
);

CREATE TABLE dw.dim_channel (
    channel_id SERIAL PRIMARY KEY,
    sales_channel varchar(20)
);


create table dw.fact_sales(
order_id varchar(50) primary key,
customer_id int,
product_id int,
date_id int,
channel_id int,
unit_sold decimal(10,2),
total_sale decimal(10,2),

foreign key (customer_id) references dw.dim_customer(customer_id),
foreign key (product_id) references dw.dim_product(product_id),
foreign key (date_id) references dw.dim_date(date_id),
foreign key (channel_id) references dw.dim_channel(channel_id)
);
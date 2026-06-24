CREATE TABLE clean_sales_data AS

SELECT
customer_id,
customer_name,
email,
phone,
city,
product_category,
product_name,
CAST(quantity AS INT) quantity,
clean_price,
clean_order_date,
payment_method

FROM sales;
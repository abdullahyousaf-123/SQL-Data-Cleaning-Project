UPDATE sales
SET customer_name = TRIM(customer_name);

UPDATE sales
SET customer_name = REPLACE(customer_name,'  ',' ');

UPDATE sales
SET customer_name = CONCAT(
    UPPER(LEFT(customer_name,1)),
    LOWER(SUBSTRING(customer_name,2))
    );


UPDATE sales
SET city = TRIM(city);

UPDATE sales
SET city = CONCAT(
    UPPER(LEFT(city,1)),
    LOWER(SUBSTRING(city,2))
    );


UPDATE sales
SET email = TRIM(email);

UPDATE sales
SET email = LOWER(email);


ALTER TABLE sales
ADD OrderDate DATE;
UPDATE sales
SET OrderDate = STR_TO_DATE(order_date,'%Y/%m/%d')
WHERE order_date LIKE '%/%';

UPDATE sales
SET OrderDate = STR_TO_DATE(order_date,'%d-%m-%Y')
WHERE order_date LIKE '%-%-%';

ALTER TABLE sales
DROP COLUMN order_date;


UPDATE sales
SET payment_method = CONCAT(
    UPPER(LEFT(payment_method,1)),
    LOWER(SUBSTRING(payment_method,2))
    );


UPDATE sales
SET price = REPLACE(price,'PKR','');

ALTER TABLE sales
MODIFY COLUMN price INT;


UPDATE sales
SET product_category = TRIM(product_category);

UPDATE sales
SET product_category = CONCAT(
    UPPER(LEFT(product_category,1)),
    LOWER(SUBSTRING(product_category,2))
    );


UPDATE sales
SET product_name = TRIM(product_name);


UPDATE sales
SET quantity = 1
WHERE quantity = '';
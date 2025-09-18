select * from product_data;
-- change the etable name
alter table `product_data`
rename to products;
select * from products_1000;
ALTER TABLE products_1000
RENAME TO products1;

SELECT * FROM products1;

-- changes the price of product 1 from 265 to 300
UPDATE products1
SET price = 300
WHERE product_id = 1;


SET SQL_SAFE_UPDATES = 0;

UPDATE products1
SET price = 300
WHERE product_id = 1;

SET SQL_SAFE_UPDATES = 1; 
 -- turn it back on

-- turn ON database security again
SET SQL_SAFE_UPDATES = 1;





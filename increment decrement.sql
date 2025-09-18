-- ten prent increase
price*1.10
-- 20% increase
price*1.20

update products1 set price=price*1.10
where `product_id`=42;
UPDATE products
SET price = price * 1.20
WHERE product_id = 42;
delete from products1;


create table cars(
id int  primary key auto_increment,
car_name varchar (20)
);
 -- insert data into it
 insert into cars(car_name)values('audi'),('DMMW'),('chevy');
  delete from cars where id=3;
  insert into cars(car_name) values ('ducati');
  select * from cars; 
  set sql_safe_updates=0
  insert into cars(car_name) values ('hyba');
  -- ddl even perfromation same th edeleted commant-----resoson is that considered the auto incresing .............hymbaringe and
  -- tuncate is delate the entere data 
  
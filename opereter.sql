select * from products1;
-- how to list the products from highest to lowest by theri price 
select * from products1 
order by price desc;

-- order by cluses -it orderes the table according to the give colum 

-- ques  i want to see whitch product has the highest stock 

select * from products1
order by stock desc
limit 1 ; 

select name ,stock from products1
order by stock desc
limit 5 ; 

-- how to display a product which has second highes price 
 
select name ,price  from products1
order by stock desc
limit 1 offset 1;


select name ,price  from products1
order by price desc
limit 1 ; 

select name ,price  from `products1`
order by stock desc
limit 1 offset 3;

select distinct (price) from `products1`
order by price desc limit 1 offset 1;

-- find the second highter salary in this orginasaction

select distinct(salary) from `products1`
order by salary desc limit 1 offset 1;

alter table products1
drop column description;

alter table products1
add description varchar(20);

select * from products1;

-- arithematic operater -- 
 select 7+10;
  select 7-10;
   select 7*10;
    select 70/7;  -- it returen value in float
     select 7%10;

select `product_id` name , price from products1 ;   



-- now add 100 ru extra in each product 

select name ,price as old_price, price + 100 as new_price from products1 ;

-- lets check how mush total values does each product has

select name , stock , price * stock as total_value from products1;

-- comparision operater <,>,<>,!=,==,<=,>=

select name , price from products1 where price > 100;

-- find the product whitch has stcok less than 200

-- find a product whitch as the price excatly 74 
select name , price from products1 where price =74;
-- find a rpoducta whictch has price not equal to 74
-- both are same --
select name , price from products1 where price <>74;
select name , price from products1 where price !=74;

-- logical operater 

-- AND operater
select name , price ,stock from products1 where price >200 AND stock < 100
order by price , stock;
 
 -- ques price less than 100 and stock more than 50
select name , price,stock from products1 where price < 100 AND stock > 50
order by price , stock; 

-- OR operators
select name , stock, price from products1 where stock>100 or price <100; 


-- NOT opereter 
select name ,price from products1 where not  price=510
limit 5;  

-- special operators
-- between
 select name , price , stock from products1 where price between 200 and 300 order by price limit 5;
 
 -- products with price between 700 to 900 and stock 200  to 300
 
 select name , price , stock from products1 where price between 700 and 900 and stock between 200 and 300;
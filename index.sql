select * from customers;
select * from customers where contactLastName='king';

explain select * from customers where  contactLastName='king';

-- creating index
create index idx_contact_lastname on customers (contactlastname );

select * from customers where country='usa';

 explain  select * from customers where country='usa';
 
 --

create index idx_country  on customers (country);


-- multi coulum index

create index idx_country_city on customers (country,city);


-- types of index 
-- 1. primary key index
	  -- create automatically when you define primary key 
-- 2. unque 
-- retrive duplicate values 
 -- 3 regualer (no unique)
 -- county or city 
-- spped up lok up --- best from couman used in where join  order by

-- 4 coposite index(multi column index )

-- use full to filter rows 

-- 5 full text index 
  -- work with charcter , varchar 
  
  -- 6 jio spacila (spasial ...jio graphic data)
  
  
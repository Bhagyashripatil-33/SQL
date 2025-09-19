
alter table `organizations-1000`
rename to organization;
select * from organization;

-- like operator -like operators is used for pattern matching 
-- companies name starting with letter 'a'

select name , country from organization where name like 'a';
-- companies namne ends with a

select name , country from organization where name like 'a%a'; 

-- list the companies who has 6 letter name 

select name from organization where name like '-----------';

-- comanies where name startes with k and has 7 letters;
select name from organization where name like 'k_______';

 -- companies name ending with ltd 
 
 select name from organization where name like ' %ltd';
 
 
 -- comapnies name where 2nd letter is execute 'e'
 
 select name from organization where  name like '_e%';
 
 -- list the companies from dairy industry 
 select name ,industry from organization  where industry ='dairy';
 
 -- companiws from plastices industry
 
 select name , industry from organization where industry='plastics';
 
 -- companiws from plastices industry dairy indusrty
  -- use 'IN ' opertore when we are looking for multiple values 
 select name , industry from organization where industry in ('plastics','dairy');
 
-- find the companies from countries 'somaliya ', 'iceland'
 select name , country  from organization where country in('somalia ','iceland');
 
 -- list how many county are somalia
 
 select * from organization;
 
 select count( name ) from organization where country ='somalia';
 
 -- find companies count from united states of amiraca
 
 select count(name ) as usa_companies from organization where country ='united states of amirica '; 
 -- get the count froom country united state of amaerica and somalia
   
   select country , count(name ) from organization 
   where country in ('united states of america','somalia');
 
 -- group by clause 
 
 select country , count (name) as no_of_companies from organization group by country;
 
 -- list the count of companies from every industry 
 
 select  industry ,count(name) from organization group by industry order by count(name) desc;
 
 -- show countries who has than 10 companies 
 
 select Industry ,count(name) from organization group by Country ;
 
 select  industry ,count(name) as count_of_companies from organization
 group by industry 
 having count(name ) > 10
 order by count(name) desc;
 
 -- show country having more than five companies 
  
  select count(name) , country from organization 
  group by country 
  having count(name)>5
  order by count(name) desc;
 
 
 

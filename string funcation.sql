
DROP TABLE IF EXISTS employees11;

CREATE TABLE employees11 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    email VARCHAR(100),
    salary DECIMAL(10,2)
);
INSERT INTO employees11 (emp_id, emp_name, email, salary) VALUES
(1, 'John Doe', 'john.doe@example.com', 40000),
(2, 'Alice Smith', 'alice.smith@gmail.com', 60000),
(3, 'Bob Johnson', 'bob@yahoo.com', 35000),
(4, 'Carol White', 'carol.white@example.com', 52000),
(5, 'David Brown', 'david.brown@gmail.com', 75000),
(6, 'Eva Green', 'eva.green@hotmail.com', 48000);

select trim (emp_name) as emp_name from employees11;


select ltrim('       mysql     ') as word ;

select rtrim("     mysql    ") as word ;

-- substrings 

select substring('mysql',1,2) as word ;

select substring('i love python',6,6) as word ;



-- lets remove domain from email
select 
    email,
    substring(email, locate('@', email) - 1) as domain
from employees;


CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    salary DECIMAL(10,2),
    department VARCHAR(50)
);
INSERT INTO employees (emp_id, first_name, last_name, salary, department) VALUES
(101, 'Amit', 'Sharma', 50000, 'HR'),
(102, 'Priya', 'Patil', 60000, 'IT'),
(103, 'Rohan', 'Deshmukh', 45000, 'Finance'),
(104, 'Sneha', 'Joshi', 70000, 'IT'),
(105, 'Vikram', 'Kadam', 55000, 'HR');
 
 alter  table employees add joining_date int ; 
 
 select * from employees ;
 
 
 alter table employees modify salary double ;
 
 ALTER TABLE employees 
RENAME COLUMN department TO dept_name;
 alter table employees add email varchar(20);
 alter table employees drop column email;
 select * from employees where dept_name ='IT';
 
 select * from employees where salary > 55000;
 
 select * from employees where first_name like 's%';
  
  update employees set salary = salary *1.10  where dept_name  ='HR';
  
  
  UPDATE employees 
SET salary = salary * 1.10
WHERE emp_id IN (
    SELECT emp_id FROM employees WHERE dept_name = 'HR'
);

DELETE FROM employees
WHERE salary < 50000;
 

-- 1. Create Departments Table
CREATE TABLE departments11 (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

-- 2. Create Employees Table
CREATE TABLE employees11 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    designation VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments11(dept_id)  -- must match table name
);

-- 3. Insert Sample Data into Departments
INSERT INTO departments11 (dept_id, dept_name, location) VALUES
(1, 'HR', 'Pune'),
(2, 'IT', 'Mumbai'),
(3, 'Finance', 'Delhi'),
(4, 'Marketing', 'Bangalore');

-- 4. Insert Sample Data into Employees
INSERT INTO employees11 (emp_id, emp_name, designation, salary, dept_id) VALUES
(101, 'Amit Sharma', 'Manager', 75000, 2),
(102, 'Bhagyashri Patil', 'HR Executive', 45000, 1),
(103, 'Rohan Desai', 'Developer', 60000, 2),
(104, 'Sneha Kulkarni', 'Accountant', 55000, 3),
(105, 'Vikram Joshi', 'Sales Executive', 40000, 4),
(106, 'Neha Gupta', 'Developer', 62000, 2),
(107, 'Rajesh Singh', 'Clerk', 30000, 3);

-- 5. Create a View: Employee + Department
CREATE VIEW emp_dept_view AS
SELECT e.emp_id, e.emp_name, d.dept_name, e.salary
FROM employees11 e
JOIN departments11 d
  ON e.dept_id = d.dept_id;
  
  



SELECT * FROM emp_dept_view;

SELECT * FROM emp_salary_view
WHERE salary > 60000;

-- create viwew 
CREATE VIEW emp_salary_view AS
SELECT emp_id, emp_name, salary
FROM employees11;

-- salary find 

SELECT * 
FROM emp_salary_view
WHERE salary > 60000;


-- hight salary 
CREATE VIEW high_salary_emp AS
SELECT emp_id, emp_name, salary
FROM employees11
WHERE salary > 60000;


-- find the employees earn more  then avrage salary with subqueries

select round (avg(salary) ,2)from employees11;

select avg(salary)from employees11;


-- find the second hight salary 

SELECT emp_id, emp_name, salary
FROM emp_salary_view
WHERE salary > (
    SELECT AVG(salary) 
    FROM emp_salary_view
);

-- using sunqueries find third highest salary

select emp_name ,salary from employees11 where dept_id in (
select dept_id from departments11 where dept_name='civil' );



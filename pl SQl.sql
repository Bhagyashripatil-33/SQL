drop table employees11 ;
CREATE TABLE employees11 (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50) NOT NULL,
    emp_dept_id INT,
    salary DECIMAL(10,2)
);
INSERT INTO employees11 (emp_name, emp_dept_id, salary) VALUES
('Amit Kumar', 101, 75000.00),
('Sneha Patil', 102, 55000.00),
('Rahul Sharma', 103, 40000.00),
('Priya Deshmukh', 101, 60000.00),
('Vikas Jadhav', 102, 48000.00),
('Anita Mehra', 103, 52000.00);


--  stored procedures 

-- group of sql statements stored in database  whitch can be
-- called whenever neede
-- 1. resable (write once, use as mush as require )
-- 2. better perfromnces 
-- 3. security - hides / masks developer logic
-- 4 easy from maintances 


-- synatax fro stored procedure 
delimiter $$ -- or //
create stored_procedure

begin 
-- sql statements 1;
-- sql statement 2 ;
end $$ 
delimiter ;



-- basic stored produre -- single statment 

DROP PROCEDURE IF EXISTS ALL_Emp_Detais;

DELIMITER $$
CREATE PROCEDURE ALL_Emp_Detais()
BEGIN
    SELECT * FROM employees11;
END $$
DELIMITER ;


CALL ALL_Emp_Detais();

-- stored procedure with input paramenter 
DELIMITER $$
CREATE PROCEDURE emp_id(IN employee_id INT)
BEGIN
    SELECT * 
    FROM employees11
    WHERE emp_id = employee_id;
END $$
DELIMITER ;

call emp_id(2);


-- create a stored procedure based on deparment id as input parameter 


DROP PROCEDURE IF EXISTS emp_by_dept;

DELIMITER $$
CREATE PROCEDURE emp_by_dept(IN dept_id INT)
BEGIN
    SELECT emp_id, emp_name, emp_dept_id, salary
    FROM employees11
    WHERE emp_dept_id = dept_id;
END $$
DELIMITER ;


CALL emp_by_dept(101);


-- area of circle 

-- pi*r*r 

pi()

-- user define function with stored pro. and in out parameter 

delimiter $$ 
create procedure area_of_circle(in radius float , out area float)
begin
      set area = pi()* redius*redius; 
      -- set area =pi()* pow(radius ,2)
end $$ 
delimiter ;

 -- calling the area of circuler 
 
 CALL area_of_circle(10, @area_of_circle);

 select @area_of_circle as area;
 
 
 -- create procedure for 
 -- perimeter of circle
 -- area of square 
 -- perimiter of rectangle
 
 
 -- 1 perimeter of circle 
 DROP PROCEDURE IF EXISTS perimeter_of_circle;

DELIMITER $$
CREATE PROCEDURE perimeter_of_circle(IN radius FLOAT, OUT perimeter FLOAT)
BEGIN
    SET perimeter = 2 * PI() * radius;
END $$
DELIMITER ;


SET @a_square = 0;
CALL area_of_square(5, @a_square);
SELECT @a_square;


-- area of square 

DROP PROCEDURE IF EXISTS area_of_square;

DELIMITER $$
CREATE PROCEDURE area_of_square(IN side FLOAT, OUT area FLOAT)
BEGIN
    SET area = side * side;
END $$
DELIMITER ;

SET @a_square = 10;
CALL area_of_square(5, @a_square);
SELECT @a_square;


-- perimiter of rectangle
 DROP PROCEDURE IF EXISTS perimeter_of_rectangle;

DELIMITER $$
CREATE PROCEDURE perimeter_of_rectangle(IN length FLOAT, IN breadth FLOAT, OUT perimeter FLOAT)
BEGIN
    SET perimeter = 2 * (length + breadth);
END $$
DELIMITER ;

SET @p_rectangle = 0;
CALL perimeter_of_rectangle(8, 5, @p_rectangle);
SELECT @p_rectangle;

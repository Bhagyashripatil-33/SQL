-- creat a table
create table emp(
e_id int ,
F_name varchar(20),
L_name varchar(20),
salary float,
address varchar(20),
joining_date date,
age tinyint,
dirth_year year,
mob_no varchar(30),
gender enum('male','female','cannot say'),
project set ('P-1','P-2','P-3','P-4')
);

INSERT INTO emp 
(e_id, F_name, L_name, salary, address, joining_date, age, dirth_year, mob_no, gender, project) 
VALUES
(101, 'Bhagyashri', 'Patil', 4000, 'Pune', '2005-02-02', 25, 2005, '9787868758876', 'Female', 'P-1');

select * from emp;
INSERT INTO emp 
(e_id, F_name, L_name, salary, address, joining_date, age, dirth_year, mob_no, gender, project) 
VALUES
(102, 'harshu', 'Patil', 5000, 'Pune', '2005-02-05', 22, 2004, '9787868758876', 'Female', 'P-2');

INSERT INTO emp 
(e_id, F_name, L_name, salary, address, joining_date, age, dirth_year, mob_no, gender, project) 
VALUES
(103, 'priya', 'Patil', 44000, 'Pune', '2004-02-02', 20, 2006, '9787868758876', 'Female', 'P-4');



-- Courses table
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50) NOT NULL,
    duration VARCHAR(20)
);

-- Students table
CREATE TABLE students1 (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(50) NOT NULL,
    age INT,
    course_id INT,
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);



-- Insert courses
INSERT INTO courses (course_name, duration) VALUES
('Computer Science', '3 Years'),
('Mathematics', '2 Years'),
('English Literature', '2 Years'),
('Physics', '3 Years');

-- Insert students
INSERT INTO students1 (student_name, age, course_id) VALUES
('Amit Sharma', 20, 1),
('Priya Mehta', 21, 2),
('Ravi Kumar', 22, 1),
('Sneha Patil', 19, 3),
('Rajesh Singh', 23, 4),
('Komal Joshi', 20, NULL);   -- student not yet assigned


--  creted the inner join example 
 SELECT *
FROM students1 s
left JOIN courses c
  ON s.student_id= c.course_id
  union
  SELECT *
FROM students1 s
right JOIN courses c
  ON s.student_id= c.course_id;
  
  

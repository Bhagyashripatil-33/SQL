-- stored produces with if statements

-- basic if statments 
DROP PROCEDURE IF EXISTS salary_category;

DELIMITER $$
CREATE PROCEDURE salary_category(IN empID INT)
BEGIN
    DECLARE emp_salary DECIMAL(10,2);
    DECLARE category VARCHAR(100);

    -- Get the employee salary
    SELECT salary INTO emp_salary
    FROM employees11
    WHERE emp_id = empID;

    -- Determine category
    IF emp_salary > 51000 THEN
        SET category = 'High Salary';
    ELSE
        SET category = 'Low Salary';
    END IF;

    -- Display salary and category
    SELECT empID AS emp_id, emp_salary AS salary, category AS sal_category;
END $$
DELIMITER ;


-- 1. Declare a variable to hold the OUT parameter
SET @sal_cat = '0';

-- 2. Call the procedure with employee ID and OUT variable
CALL salary_category(2, @sal_cat);

-- 3. Check the result
SELECT @sal_cat AS salary_category;


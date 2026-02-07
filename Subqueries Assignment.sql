create database Subquery_Assingn;
use Subquery_Assingn;

CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id VARCHAR(5),
    salary INT
);

INSERT INTO employee (emp_id, name, department_id, salary) VALUES
(101, 'Abhishek', 'D01', 62000),
(102, 'Shubham', 'D01', 58000),
(103, 'Priya', 'D02', 67000),
(104, 'Rohit', 'D02', 64000),
(105, 'Neha', 'D03', 72000),
(106, 'Aman', 'D03', 55000),
(107, 'Ravi', 'D04', 60000),
(108, 'Sneha', 'D04', 75000),
(109, 'Kiran', 'D05', 70000),
(110, 'Tanuja', 'D05', 65000);


CREATE TABLE department (
    department_id VARCHAR(5) PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO department (department_id, department_name, location) VALUES
('D01', 'Sales', 'Mumbai'),
('D02', 'Marketing', 'Delhi'),
('D03', 'Finance', 'Pune'),
('D04', 'HR', 'Bengaluru'),
('D05', 'IT', 'Hyderabad');


CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    emp_id INT,
    sale_amount INT,
    sale_date DATE,
    FOREIGN KEY (emp_id) REFERENCES employee(emp_id)
);

INSERT INTO sales (sale_id, emp_id, sale_amount, sale_date) VALUES
(201, 101, 4500, '2025-01-05'),
(202, 102, 7800, '2025-01-10'),
(203, 103, 6700, '2025-01-14'),
(204, 104, 12000, '2025-01-20'),
(205, 105, 9800, '2025-02-02'),
(206, 106, 10500, '2025-02-05'),
(207, 107, 3200, '2025-02-09'),
(208, 108, 5100, '2025-02-15'),
(209, 109, 3900, '2025-02-20'),
(210, 110, 7200, '2025-03-01');


# Basic Level
# Q1. Retrieve the names of employees who earn more than the average salary of all employees.

SELECT EMP_ID, NAME FROM
EMPLOYEE
WHERE SALARY > (SELECT avg(salary) from employee);

# Q2. Find the employees who belong to the department with the highest average salary.

SELECT emp_id, name , department_id
FROM EMPLOYEE 
WHERE DEPARTMENT_ID = (SELECT  department_id FROM 
                       EMPLOYEE 
					   GROUP BY DEPARTMENT_ID
					   ORDER BY AVG(SALARY) DESC
                       LIMIT 1);

# Q3.List all employees who have made at least one sale.

SELECT emp_id, name
FROM employee
WHERE emp_id IN (
    SELECT emp_id
    FROM sales);

# Q4.Find the employee with the highest sale amount.

SELECT 
    EMP_ID, NAME
FROM
    EMPLOYEE
WHERE
    EMP_ID = (SELECT 
            EMP_ID
        FROM
            SALES
        WHERE
            sale_amount = (SELECT 
                    MAX(sale_amount)
                FROM
                    SALES));

# Q5. Retrieve the names of employees whose salaries are higher than Shubham’s salary.

SELECT 
    name
FROM
    EMPLOYEE
WHERE
    salary > (SELECT 
            SALARY
        FROM
            EMPLOYEE
        WHERE
            NAME = 'Shubham');

                  -- Intermediate Level
-- Q1. Find employees who work in the same department as Abhishek.

SELECT 
    NAME
FROM
    EMPLOYEE
WHERE
    DEPARTMENT_ID = (SELECT 
            DEPARTMENT_ID
        FROM
            EMPLOYEE
        WHERE
            NAME = 'Abhishek');
            
-- Q2. List departments that have at least one employee earning more than ₹60,000.

SELECT department_name FROM DEPARTMENT
WHERE department_id IN (SELECT DEPARTMENT_ID FROM EMPLOYEE
                 WHERE SALARY > 60000);
                 
-- Q3. Find the department name of the employee who made the highest sale.

SELECT 
    department_name
FROM
    department
WHERE
    department_id = (SELECT 
            department_id
        FROM
            employee
        WHERE
            emp_id = (SELECT 
                    emp_id
                FROM
                    sales
                WHERE
                    sale_amount = (SELECT 
                            MAX(sale_amount)
                        FROM
                            sales)));

-- Q4. Retrieve employees who have made sales greater than the average sale amount.

SELECT DISTINCT E.EMP_ID , E.NAME FROM
EMPLOYEE E
WHERE E.EMP_ID IN 
(SELECT EMP_ID FROM SALES
WHERE SALE_AMOUNT > (SELECT AVG(SALE_AMOUNT) FROM SALES));
				
-- Q5. Find the total sales made by employees who earn more than the average salary

SELECT SUM(SALE_AMOUNT) AS TOTAL_SALE FROM SALES
WHERE EMP_ID IN
(SELECT EMP_ID FROM
EMPLOYEE WHERE SALARY > 
(SELECT AVG(SALARY) FROM EMPLOYEE));

               -- JOIN BASED
   
 SELECT SUM(s.sale_amount) AS total_sale
FROM sales s
JOIN employee e 
    ON s.emp_id = e.emp_id
WHERE e.salary > (
    SELECT AVG(salary)
    FROM employee
);
  
                     -- Advanced Level
                     
# Q1. Find employees who have not made any sales.

SELECT E.NAME
FROM EMPLOYEE E JOIN
SALES S ON
E.EMP_ID = S.EMP_ID
WHERE E.EMP_ID NOT IN (SELECT EMP_ID FROM SALES);

# Q2. List departments where the average salary is above ₹55,000.

SELECT DEPARTMENT_NAME FROM DEPARTMENT
WHERE DEPARTMENT_ID IN
 (SELECT DEPARTMENT_ID FROM EMPLOYEE
                 GROUP BY DEPARTMENT_ID
                 HAVING AVG(SALARY) > 55000);

# Q3. Retrieve department names where the total sales exceed ₹10,000.

SELECT department_name
FROM department
WHERE department_id IN (
    SELECT e.department_id
    FROM employee e
    JOIN sales s
      ON e.emp_id = s.emp_id
    GROUP BY e.department_id
    HAVING SUM(s.sale_amount) > 10000
);

                    -- BY USING JOIN

SELECT d.department_name
FROM sales s
JOIN employee e
    ON s.emp_id = e.emp_id
JOIN department d
    ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING SUM(s.sale_amount) > 10000;

# Q4. Find the employee who has made the second-highest sale.

SELECT E.EMP_ID , E.NAME FROM
EMPLOYEE E JOIN SALES S 
ON E.EMP_ID = S.EMP_ID
WHERE S.SALE_AMOUNT =
(SELECT MAX(sale_amount) FROM
SALES
WHERE sale_amount <
(SELECT MAX(sale_amount) FROM SALES));

# Q5. Retrieve the names of employees whose salary is greater than the highest sale amount recorded.
   
   SELECT NAME FROM EMPLOYEE
   WHERE SALARY >
   (SELECT MAX(sale_amount) FROM SALES);
   
   
   






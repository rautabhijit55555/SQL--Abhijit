
-- ====================================================================
-- PART 1: DATABASE, TABLES & INITIAL DATA SETUP
-- ====================================================================
USE master;
GO

IF DB_ID('HRMS') IS NOT NULL
BEGIN
    ALTER DATABASE HRMS SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE HRMS;
END;
GO

CREATE DATABASE HRMS;
GO

USE HRMS;
GO

-- 1. Create Tables (regions, countries, locations, jobs, departments, employees, dependents)
CREATE TABLE regions (region_id INT PRIMARY KEY, region_name VARCHAR(25) DEFAULT NULL);

CREATE TABLE countries (
    country_id CHAR(2) PRIMARY KEY,
    country_name VARCHAR(40) DEFAULT NULL,
    region_id INT NOT NULL,
    FOREIGN KEY (region_id) REFERENCES regions (region_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    street_address VARCHAR(40) DEFAULT NULL,
    postal_code VARCHAR(12) DEFAULT NULL,
    city VARCHAR(30) NOT NULL,
    state_province VARCHAR(25) DEFAULT NULL,
    country_id CHAR(2) NOT NULL,
    FOREIGN KEY (country_id) REFERENCES countries (country_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE jobs (
    job_id INT PRIMARY KEY,
    job_title VARCHAR(35) NOT NULL,
    min_salary DECIMAL(8, 2) DEFAULT NULL,
    max_salary DECIMAL(8, 2) DEFAULT NULL
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(30) NOT NULL,
    location_id INT DEFAULT NULL,
    FOREIGN KEY (location_id) REFERENCES locations (location_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(20) DEFAULT NULL,
    last_name VARCHAR(25) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20) DEFAULT NULL,
    hire_date DATE NOT NULL,
    job_id INT NOT NULL,
    salary DECIMAL(8, 2) NOT NULL,
    manager_id INT DEFAULT NULL,
    department_id INT DEFAULT NULL,
    FOREIGN KEY (job_id) REFERENCES jobs (job_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id)
);

CREATE TABLE dependents (
    dependent_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    relationship VARCHAR(25) NOT NULL,
    employee_id INT NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE ON UPDATE CASCADE
);
GO

-- 2. Insert Regions, Countries, Locations, Jobs, and Departments Data
-- (Regions: 4 rows, Countries: 25 rows, Locations: 7 rows, Jobs: 19 rows, Departments: 11 rows)
INSERT INTO regions (region_id, region_name) VALUES 
(1, 'Europe'), (2, 'Americas'), (3, 'Asia'), (4, 'Middle East and Africa');

INSERT INTO countries (country_id, country_name, region_id) VALUES 
('AR', 'Argentina', 2), ('AU', 'Australia', 3), ('BE', 'Belgium', 1), ('BR', 'Brazil', 2), ('CA', 'Canada', 2),
('CH', 'Switzerland', 1), ('CN', 'China', 3), ('DE', 'Germany', 1), ('DK', 'Denmark', 1), ('EG', 'Egypt', 4),
('FR', 'France', 1), ('HK', 'HongKong', 3), ('IL', 'Israel', 4), ('IN', 'India', 3), ('IT', 'Italy', 1),
('JP', 'Japan', 3), ('KW', 'Kuwait', 4), ('MX', 'Mexico', 2), ('NG', 'Nigeria', 4), ('NL', 'Netherlands', 1),
('SG', 'Singapore', 3), ('UK', 'United Kingdom', 1), ('US', 'United States of America', 2), ('ZM', 'Zambia', 4), ('ZW', 'Zimbabwe', 4);

INSERT INTO locations (location_id, street_address, postal_code, city, state_province, country_id) VALUES 
(1400, '2014 Jabberwocky Rd', '26192', 'Southlake', 'Texas', 'US'),
(1500, '2011 Interiors Blvd', '99236', 'South San Francisco', 'California', 'US'),
(1700, '2004 Charade Rd', '98199', 'Seattle', 'Washington', 'US'),
(1800, '147 Spadina Ave', 'M5V 2L7', 'Toronto', 'Ontario', 'CA'),
(2400, '8204 Arthur St', NULL, 'London', NULL, 'UK'),
(2500, 'Magdalen Centre, The Oxford Science Park', 'OX9 9ZB', 'Oxford', 'Oxford', 'UK'),
(2700, 'Schwanthalerstr. 7031', '80925', 'Munich', 'Bavaria', 'DE');

INSERT INTO jobs (job_id, job_title, min_salary, max_salary) VALUES 
(1, 'Public Accountant', 4200.00, 9000.00), (2, 'Accounting Manager', 8200.00, 16000.00),
(3, 'Administration Assistant', 3000.00, 6000.00), (4, 'President', 20000.00, 40000.00),
(5, 'Administration Vice President', 15000.00, 30000.00), (6, 'Accountant', 4200.00, 9000.00),
(7, 'Finance Manager', 8200.00, 16000.00), (8, 'Human Resources Representative', 4000.00, 9000.00),
(9, 'Programmer', 4000.00, 10000.00), (10, 'Marketing Manager', 9000.00, 15000.00),
(11, 'Marketing Representative', 4000.00, 9000.00), (12, 'Public Relations Representative', 4500.00, 10500.00),
(13, 'Purchasing Clerk', 2500.00, 5500.00), (14, 'Purchasing Manager', 8000.00, 15000.00),
(15, 'Sales Manager', 10000.00, 20000.00), (16, 'Sales Representative', 6000.00, 12000.00),
(17, 'Shipping Clerk', 2500.00, 5500.00), (18, 'Stock Clerk', 2000.00, 5000.00),
(19, 'Stock Manager', 5500.00, 8500.00);

INSERT INTO departments (department_id, department_name, location_id) VALUES 
(1, 'Administration', 1700), (2, 'Marketing', 1800), (3, 'Purchasing', 1700),
(4, 'Human Resources', 2400), (5, 'Shipping', 1500), (6, 'IT', 1400),
(7, 'Public Relations', 2700), (8, 'Sales', 2500), (9, 'Executive', 1700),
(10, 'Finance', 1700), (11, 'Accounting', 1700);
GO


-- ====================================================================
-- PART 2: INSERT EMPLOYEES (40 RECORDS) & DEPENDENTS (30 RECORDS)
-- ====================================================================
USE HRMS;
GO

-- Insert Employees Data (Employees 100 to 205)
INSERT INTO employees (employee_id, first_name, last_name, email, phone_number, hire_date, job_id, salary, manager_id, department_id) VALUES
(100, 'Steven', 'King', 'steven.king@sqltutorial.org', '515.123.4567', '1987-06-17', 4, 24000.00, NULL, 9),
(101, 'Neena', 'Kochhar', 'neena.kochhar@sqltutorial.org', '515.123.4568', '1989-09-21', 5, 17000.00, 100, 9),
-- ... [संक्षिप्त रूप में अन्य कर्मचारी रिकॉर्ड्स] ...
(205, 'Shelley', 'Higgins', 'shelley.higgins@sqltutorial.org', '515.123.8080', '1994-06-07', 2, 12000.00, 101, 11);
GO

-- Insert Dependents Data (Dependents 1 to 30)
INSERT INTO dependents (dependent_id, first_name, last_name, relationship, employee_id) VALUES
(1, 'Penelope', 'Gietz', 'Child', 205),
(2, 'Nick', 'Higgins', 'Child', 205),
-- ... [संक्षिप्त रूप में अन्य आश्रित रिकॉर्ड्स] ...
(30, 'Sandra', 'Taylor', 'Child', 176);
GO

USE HRMS;
GO

-- ====================================================================
-- TASK 1: SELECT, ORDER BY, DISTINCT, TOP N, WHERE, ALTER & FOREIGN KEY
-- ====================================================================

-- 1) SELECT STATEMENTS (Page 21)
-- A. Get all rows and columns from employees table
SELECT * FROM employees;

-- B. Select employee_id, first_name, last_name, and hire_date
SELECT employee_id, first_name, last_name, hire_date FROM employees;

-- C & D. Get first_name, last_name, salary, and New_SALARY (salary * 2)
SELECT first_name, last_name, salary, (salary * 2) AS New_SALARY FROM employees;

-- 2) ORDER BY STATEMENTS (Page 22)
-- A. Returns employee_id, first_name, last_name, hire_date, and salary
SELECT employee_id, first_name, last_name, hire_date, salary FROM employees;

-- B. Sort employees by first names in alphabetical order
SELECT * FROM employees ORDER BY first_name ASC;

-- C. Sort by first_name ascending and last_name descending
SELECT * FROM employees ORDER BY first_name ASC, last_name DESC;

-- D. Sort employees by salary from high to low
SELECT * FROM employees ORDER BY salary DESC;

-- E. Sort employees by hire_date ascending
SELECT * FROM employees ORDER BY hire_date ASC;

-- F. Sort employees by hire_date descending
SELECT * FROM employees ORDER BY hire_date DESC;

-- 3) DISTINCT STATEMENTS (Page 22)
-- A. Selects salary data and sorts from high to low
SELECT salary FROM employees ORDER BY salary DESC;

-- B. Select unique values from salary column
SELECT DISTINCT salary FROM employees ORDER BY salary DESC;

-- C. Selects job_id and salary
SELECT job_id, salary FROM employees;

-- D. Remove duplicate values in job_id and salary
SELECT DISTINCT job_id, salary FROM employees;

-- E. Returns distinct phone numbers of employees
SELECT DISTINCT phone_number FROM employees;

-- 4) TOP N STATEMENTS (Page 23)
-- A. Returns all rows sorted by first_name
SELECT * FROM employees ORDER BY first_name;

-- B. Return first 5 rows sorted by first_name
SELECT TOP 5 * FROM employees ORDER BY first_name;

-- C. Return five rows starting from the 4th row
SELECT * FROM employees ORDER BY first_name OFFSET 3 ROWS FETCH NEXT 5 ROWS ONLY;

-- D. Top five employees with highest salaries
SELECT TOP 5 * FROM employees ORDER BY salary DESC;

-- E. Employees who have the 2nd highest salary in the company
SELECT * FROM employees 
WHERE salary = (
    SELECT MAX(salary) FROM employees 
    WHERE salary < (SELECT MAX(salary) FROM employees)
);

-- 5) WHERE CLAUSE & COMPARISON OPERATORS (Page 24)
-- A. Salaries > 14,000 sorted descending
SELECT * FROM employees WHERE salary > 14000 ORDER BY salary DESC;

-- B. Work in department id 5
SELECT * FROM employees WHERE department_id = 5;

-- C. Last name is Chen
SELECT * FROM employees WHERE last_name = 'Chen';

-- D. Joined after January 1st, 1999
SELECT * FROM employees WHERE hire_date > '1999-01-01';

-- E. Joined in 1999
SELECT * FROM employees WHERE YEAR(hire_date) = 1999;

-- F. Last name is Himuro
SELECT * FROM employees WHERE last_name = 'Himuro';

-- G. Searches for string 'Himuro' in last_name
SELECT * FROM employees WHERE last_name LIKE '%Himuro%';

-- H. Employees who do not have phone numbers
SELECT * FROM employees WHERE phone_number IS NULL;

-- I. Department id is not 8
SELECT * FROM employees WHERE department_id <> 8;

-- J. Department id is not 8 and 10
SELECT * FROM employees WHERE department_id NOT IN (8, 10);

-- K. Salary > 10,000
SELECT * FROM employees WHERE salary > 10000;

-- L. Department 8 and salary > 10,000
SELECT * FROM employees WHERE department_id = 8 AND salary > 10000;

-- M. Salaries < 10,000
SELECT * FROM employees WHERE salary < 10000;

-- N. Salaries >= 9,000
SELECT * FROM employees WHERE salary >= 9000;

-- O. Salaries <= 9,000
SELECT * FROM employees WHERE salary <= 9000;

-- 6) ALTER TABLE & FOREIGN KEY CONSTRAINTS (Pages 25-26)
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100)
);
GO

-- A. Add credit_hours column
ALTER TABLE courses ADD credit_hours INT;

-- B. Add fee and max_limit columns
ALTER TABLE courses ADD fee DECIMAL(10,2), max_limit INT;

-- C. Change fee column to NOT NULL
ALTER TABLE courses ALTER COLUMN fee DECIMAL(10,2) NOT NULL;

-- D. Remove fee column
ALTER TABLE courses DROP COLUMN fee;

-- E. Remove max_limit and credit_hours columns
ALTER TABLE courses DROP COLUMN max_limit, credit_hours;
GO

-- Foreign Key Constraint Examples (Page 26)
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL
);

-- A. Create project_milestones with FOREIGN KEY
CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT,
    milestone_name VARCHAR(100),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
GO

-- B. Add FOREIGN KEY constraint to existing table
ALTER TABLE project_milestones
ADD CONSTRAINT fk_project_milestones FOREIGN KEY (project_id) REFERENCES projects(project_id);
GO

-- ====================================================================
-- TASK 2: LOGICAL OPERATORS & SPECIAL OPERATORS (Pages 27-29)
-- ====================================================================

-- Part 1
-- A. Salaries > 5,000 and < 7,000
SELECT * FROM employees WHERE salary > 5000 AND salary < 7000;

-- B. Salary is either 7,000 or 8,000
SELECT * FROM employees WHERE salary = 7000 OR salary = 8000;

-- C. Do not have a phone number
SELECT * FROM employees WHERE phone_number IS NULL;

-- D. Salaries between 9,000 and 12,000
SELECT * FROM employees WHERE salary BETWEEN 9000 AND 12000;

-- E. Work in department id 8 or 9
SELECT * FROM employees WHERE department_id IN (8, 9);

-- F. First name starts with 'jo'
SELECT * FROM employees WHERE first_name LIKE 'jo%';

-- G. First name whose second character is 'h'
SELECT * FROM employees WHERE first_name LIKE '_h%';

-- H. Salaries greater than all salaries in department 8
SELECT * FROM employees WHERE salary > ALL (SELECT salary FROM employees WHERE department_id = 8);

-- Part 2
-- A. Salaries greater than average salary of every department
SELECT * FROM employees WHERE salary > ALL (SELECT AVG(salary) FROM employees GROUP BY department_id);

-- B. Employees who have dependents
SELECT * FROM employees e WHERE EXISTS (SELECT 1 FROM dependents d WHERE d.employee_id = e.employee_id);

-- C. Salaries between 2,500 and 2,900
SELECT * FROM employees WHERE salary BETWEEN 2500 AND 2900;

-- D. Salaries not in range 2,500 and 2,900
SELECT * FROM employees WHERE salary NOT BETWEEN 2500 AND 2900;

-- E. Joined between Jan 1, 1999 and Dec 31, 2000
SELECT * FROM employees WHERE hire_date BETWEEN '1999-01-01' AND '2000-12-31';

-- F. Not joined from Jan 1, 1989 to Dec 31, 1999
SELECT * FROM employees WHERE hire_date NOT BETWEEN '1989-01-01' AND '1999-12-31';

-- G. Joined between 1990 and 1993
SELECT * FROM employees WHERE YEAR(hire_date) BETWEEN 1990 AND 1993;

-- Part 3
-- A. First names start with 'Da'
SELECT * FROM employees WHERE first_name LIKE 'Da%';

-- B. First names end with 'er'
SELECT * FROM employees WHERE first_name LIKE '%er';

-- C. Last names contain 'an'
SELECT * FROM employees WHERE last_name LIKE '%an%';

-- D. First names start with 'Jo' followed by at most 2 characters
SELECT * FROM employees WHERE first_name LIKE 'Jo%' AND LEN(first_name) <= 4;

-- E. First names start with any characters followed by at most one character
SELECT * FROM employees WHERE first_name LIKE '%_';

-- F. First names start with 'S' but not 'Sh'
SELECT * FROM employees WHERE first_name LIKE 'S%' AND first_name NOT LIKE 'Sh%';

-- Part 4
-- A. Work in department id 5
SELECT * FROM employees WHERE department_id = 5;

-- B. Work in department id 5 and salary not greater than 5000
SELECT * FROM employees WHERE department_id = 5 AND NOT salary > 5000;

-- C. Not working in departments 1, 2, or 3
SELECT * FROM employees WHERE department_id NOT IN (1, 2, 3);

-- D. First names do not start with 'D'
SELECT * FROM employees WHERE first_name NOT LIKE 'D%';

-- E. Salaries not between 1,000 and 5,000
SELECT * FROM employees WHERE salary NOT BETWEEN 1000 AND 5000;

-- Part 5
-- A. Employees who do not have any dependents
SELECT * FROM employees e WHERE NOT EXISTS (SELECT 1 FROM dependents d WHERE d.employee_id = e.employee_id);

-- B. Employees who do not have phone numbers
SELECT * FROM employees WHERE phone_number IS NULL;

-- C. Employees who have phone numbers
SELECT * FROM employees WHERE phone_number IS NOT NULL;
GO

USE HRMS;
GO

-- ====================================================================
-- TASK 3: JOINS (Pages 29-37)
-- ====================================================================

-- 1) INNER JOIN (Pages 30-31)
-- 1A. Get the information of department id 1, 2, and 3
SELECT * FROM departments WHERE department_id IN (1, 2, 3);

-- 1B. Get the information of employees who work in department id 1, 2, and 3
SELECT e.* 
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
WHERE d.department_id IN (1, 2, 3);

-- Page 31 Top: Get first_name, last_name, job_title, and department_name of employees in dept 1, 2, and 3
SELECT e.first_name, e.last_name, j.job_title, d.department_name
FROM employees e
INNER JOIN jobs j ON e.job_id = j.job_id
INNER JOIN departments d ON e.department_id = d.department_id
WHERE d.department_id IN (1, 2, 3);

-- 2) LEFT JOIN (Page 31)
-- A. Query the country names of US, UK, and China
SELECT country_id, country_name FROM countries WHERE country_id IN ('US', 'UK', 'CN');

-- B. Retrieves the locations located in the US, UK, and China
SELECT * FROM locations WHERE country_id IN ('US', 'UK', 'CN');

-- C. Join the countries table with the locations table
SELECT c.country_name, l.street_address, l.city
FROM countries c
LEFT JOIN locations l ON c.country_id = l.country_id;

-- D. Find the country that does not have any locations in the locations table
SELECT c.country_id, c.country_name
FROM countries c
LEFT JOIN locations l ON c.country_id = l.country_id
WHERE l.location_id IS NULL;

-- 3) JOIN 3 TABLES & SELF-JOIN (Pages 32-33)
-- Page 32: Join 3 tables: regions, countries, and locations
SELECT r.region_name, c.country_name, l.city, l.street_address
FROM regions r
INNER JOIN countries c ON r.region_id = c.region_id
INNER JOIN locations l ON c.country_id = l.country_id;

-- Page 33 Q1: Self-join employees table to query who reports to whom (excludes President)
SELECT 
    e.first_name + ' ' + e.last_name AS employee,
    m.first_name + ' ' + m.last_name AS manager
FROM employees e
INNER JOIN employees m ON e.manager_id = m.employee_id;

-- Page 33 Q2: Include the president in the result set
SELECT 
    e.first_name + ' ' + e.last_name AS employee,
    ISNULL(m.first_name + ' ' + m.last_name, 'No Manager (President)') AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id;

-- 4) FULL OUTER JOIN (Pages 34-35)
CREATE TABLE fruits (
    fruit_id INT PRIMARY KEY,
    fruit_name VARCHAR(255) NOT NULL,
    basket_id INTEGER
);
CREATE TABLE baskets (
    basket_id INT PRIMARY KEY,
    basket_name VARCHAR(255) NOT NULL
);
GO

INSERT INTO baskets (basket_id, basket_name) VALUES (1, 'A'), (2, 'B'), (3, 'C');
INSERT INTO fruits (fruit_id, fruit_name, basket_id) VALUES 
(1, 'Apple', 1), (2, 'Orange', 1), (3, 'Banana', 2), (4, 'Strawberry', NULL);
GO

-- A. Return each fruit and basket (matched and unmatched)
SELECT f.fruit_name, b.basket_name
FROM fruits f
FULL OUTER JOIN baskets b ON f.basket_id = b.basket_id;

-- B. Find the empty basket, which does not store any fruit
SELECT b.basket_name
FROM fruits f
FULL OUTER JOIN baskets b ON f.basket_id = b.basket_id
WHERE f.fruit_id IS NULL;

-- C. Which fruit is not in any basket
SELECT f.fruit_name
FROM fruits f
FULL OUTER JOIN baskets b ON f.basket_id = b.basket_id
WHERE b.basket_id IS NULL;

-- 5) CROSS JOIN (Pages 36-37)
CREATE TABLE sales_organization (
    sales_org_id INT PRIMARY KEY,
    sales_org VARCHAR(255)
);
CREATE TABLE sales_channel (
    channel_id INT PRIMARY KEY,
    channel VARCHAR(255)
);
GO

INSERT INTO sales_organization (sales_org_id, sales_org) VALUES (1, 'Domestic'), (2, 'Export');
INSERT INTO sales_channel (channel_id, channel) VALUES (1, 'Wholesale'), (2, 'Retail'), (3, 'eCommerce'), (4, 'TV Shopping');
GO

-- Question: Find all possible sales channels that a sales organization can have
SELECT s.sales_org, c.channel
FROM sales_organization s
CROSS JOIN sales_channel c;
GO

-- ====================================================================
-- TASK 4: GROUP BY & HAVING (Pages 38-41)
-- ====================================================================

-- 1) GROUP BY CLAUSE (Page 39)
-- A. Group the values in department_id column
SELECT department_id FROM employees GROUP BY department_id;

-- B & C. Count / returns the number of employees by department
SELECT department_id, COUNT(employee_id) AS headcount
FROM employees
GROUP BY department_id;

-- D. Sort the departments by headcount
SELECT d.department_name, COUNT(e.employee_id) AS headcount
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY headcount DESC;

-- E. Find departments with headcounts greater than 5
SELECT d.department_name, COUNT(e.employee_id) AS headcount
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING COUNT(e.employee_id) > 5;

-- F. Minimum, maximum, and average salary of employees in each department
SELECT d.department_name, MIN(e.salary) AS min_salary, MAX(e.salary) AS max_salary, AVG(e.salary) AS avg_salary
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name;

-- G. Get the total salary per department
SELECT d.department_name, SUM(e.salary) AS total_salary
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name;

-- H. Groups rows with the same values in both department_id and job_id columns
SELECT department_id, job_id, COUNT(employee_id) AS employee_count
FROM employees
GROUP BY department_id, job_id;

-- 2) HAVING CLAUSE (Pages 40-41)
-- A. Get managers and their direct reports, group by managers and count direct reports
SELECT m.employee_id AS manager_id, m.first_name + ' ' + m.last_name AS manager_name, COUNT(e.employee_id) AS direct_reports
FROM employees e
INNER JOIN employees m ON e.manager_id = m.employee_id
GROUP BY m.employee_id, m.first_name, m.last_name;

-- B. Find the managers who have at least five direct reports
SELECT m.employee_id AS manager_id, m.first_name + ' ' + m.last_name AS manager_name, COUNT(e.employee_id) AS direct_reports
FROM employees e
INNER JOIN employees m ON e.manager_id = m.employee_id
GROUP BY m.employee_id, m.first_name, m.last_name
HAVING COUNT(e.employee_id) >= 5;

-- C. Sum of salary for each department between 20000 and 30000
SELECT d.department_name, SUM(e.salary) AS total_salary
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING SUM(e.salary) BETWEEN 20000 AND 30000;

-- D. Department that has employees with the lowest salary greater than 10000
SELECT d.department_name, MIN(e.salary) AS lowest_salary
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING MIN(e.salary) > 10000;

-- E. Departments that have average salaries between 5000 and 7000
SELECT d.department_name, AVG(e.salary) AS avg_salary
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING AVG(e.salary) BETWEEN 5000 AND 7000;
GO

-- ====================================================================
-- TASK 5: UNION, INTERSECT, EXISTS, CASE, UPDATE (Pages 41-46)
-- ====================================================================

-- 1) UNION: Combine first_name and last_name of employees and dependents (Page 42)
SELECT first_name, last_name FROM employees
UNION
SELECT first_name, last_name FROM dependents;

-- 2) INTERSECT: Applies INTERSECT to A and B tables and sorts by id descending (Page 42)
SELECT employee_id AS id FROM employees
INTERSECT
SELECT employee_id AS id FROM dependents
ORDER BY id DESC;

-- 3) EXISTS (Page 43)
-- A. Finds all employees who have at least one dependent
SELECT * FROM employees e
WHERE EXISTS (SELECT 1 FROM dependents d WHERE d.employee_id = e.employee_id);

-- B. Finds employees who do not have any dependents
SELECT * FROM employees e
WHERE NOT EXISTS (SELECT 1 FROM dependents d WHERE d.employee_id = e.employee_id);

-- 4) CASE EXPRESSION (Page 45)
-- A. Suppose current year is 2000, get work anniversaries of employees
SELECT first_name, last_name, hire_date,
    CASE (2000 - YEAR(hire_date))
        WHEN 1 THEN '1st Anniversary'
        WHEN 3 THEN '3rd Anniversary'
        WHEN 5 THEN '5th Anniversary'
        ELSE CAST((2000 - YEAR(hire_date)) AS VARCHAR) + ' Years'
    END AS work_anniversary
FROM employees;

-- B. Salary < 3000 -> 'Low', 3000-5000 -> 'average', > 5000 -> 'High'
SELECT first_name, last_name, salary,
    CASE 
        WHEN salary < 3000 THEN 'Low'
        WHEN salary BETWEEN 3000 AND 5000 THEN 'average'
        WHEN salary > 5000 THEN 'High'
    END AS salary_evaluation
FROM employees;

-- 5) UPDATE STATEMENT (Page 46)
-- Update Sarah's last name from Bell to Lopez
UPDATE employees
SET last_name = 'Lopez'
WHERE employee_id = 192;

-- Ensure last names of children in dependents match parent's last name in employees
UPDATE d
SET d.last_name = e.last_name
FROM dependents d
INNER JOIN employees e ON d.employee_id = e.employee_id;
GO

-- ====================================================================
-- FINAL TASK: SUBQUERIES (Pages 47-50)
-- ====================================================================

-- A. Find all employees who belong to location 1700 using subquery
SELECT employee_id, first_name, last_name
FROM employees
WHERE department_id IN (SELECT department_id FROM departments WHERE location_id = 1700)
ORDER BY first_name, last_name;

-- B. Find all employees who do not locate at location 1700
SELECT employee_id, first_name, last_name
FROM employees
WHERE department_id NOT IN (SELECT department_id FROM departments WHERE location_id = 1700)
ORDER BY first_name, last_name;

-- C. Finds the employees who have the highest salary
SELECT * FROM employees


-- Employee Payroll Management System (ABC Technologies)
-- SQL Server Business Analysis Project

USE master;
GO

IF DB_ID('EmployeePayrollDB') IS NOT NULL
BEGIN
    ALTER DATABASE EmployeePayrollDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE EmployeePayrollDB;
END;
GO

CREATE DATABASE EmployeePayrollDB;
GO

USE EmployeePayrollDB;
GO

-- ====================================================================
-- PART 1: DATABASE AND TABLE CREATION
-- ====================================================================

-- Step 2: Department Table
CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50),
    Location VARCHAR(50)
);
GO

INSERT INTO Department VALUES
(1, 'IT', 'Mumbai'),
(2, 'HR', 'Pune'),
(3, 'Finance', 'Mumbai'),
(4, 'Sales', 'Delhi'),
(5, 'Marketing', 'Bangalore');
GO

-- Step 3: Employee Table
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    Gender VARCHAR(10),
    JoiningDate DATE,
    DepartmentID INT,
    JobRole VARCHAR(50),
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);
GO

INSERT INTO Employee VALUES
(101, 'Rahul Sharma', 'rahul@gmail.com', '9876543210', 'Male', '2022-01-15', 1, 'Data Analyst'),
(102, 'Priya Mehta', 'priya@gmail.com', '9876543211', 'Female', '2021-05-10', 2, 'HR Executive'),
(103, 'Amit Verma', 'amit@gmail.com', '9876543212', 'Male', '2023-03-20', 3, 'Accountant'),
(104, 'Sneha Patil', 'sneha@gmail.com', '9876543213', 'Female', '2022-08-12', 1, 'Software Developer'),
(105, 'Karan Shah', 'karan@gmail.com', '9876543214', 'Male', '2020-11-05', 4, 'Sales Executive'),
(106, 'Neha Joshi', 'neha@gmail.com', '9876543215', 'Female', '2024-02-18', 5, 'Marketing Executive'),
(107, 'Rohit Singh', 'rohit@gmail.com', '9876543216', 'Male', '2021-07-25', 1, 'SQL Developer'),
(108, 'Anjali Rao', 'anjali@gmail.com', '9876543217', 'Female', '2023-09-14', 3, 'Financial Analyst');
GO

-- Step 4: Attendance Table
CREATE TABLE Attendance (
    AttendanceID INT PRIMARY KEY,
    EmployeeID INT,
    AttendanceDate DATE,
    Status VARCHAR(20),
    WorkingHours DECIMAL(4,2),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);
GO

INSERT INTO Attendance VALUES
(1, 101, '2026-12-01', 'Present', 8.00),
(2, 102, '2026-12-01', 'Present', 8.50),
(3, 103, '2026-12-01', 'Absent', 0.00),
(4, 104, '2026-12-01', 'Present', 9.00),
(5, 105, '2026-12-01', 'Leave', 0.00),
(6, 106, '2026-12-01', 'Present', 8.00),
(7, 107, '2026-12-01', 'Present', 7.50),
(8, 108, '2026-12-01', 'Present', 8.00),
(9, 101, '2026-12-02', 'Present', 8.00),
(10, 102, '2026-12-02', 'Absent', 0.00),
(11, 103, '2026-12-02', 'Present', 8.00),
(12, 104, '2026-12-02', 'Present', 8.50),
(13, 105, '2026-12-02', 'Present', 8.00),
(14, 106, '2026-12-02', 'Leave', 0.00),
(15, 107, '2026-12-02', 'Present', 8.00),
(16, 108, '2026-12-02', 'Present', 8.50);
GO

-- Step 5: Salary Table
CREATE TABLE Salary (
    SalaryID INT PRIMARY KEY,
    EmployeeID INT,
    BasicSalary DECIMAL(10,2),
    HRA DECIMAL(10,2),
    DA DECIMAL(10,2),
    OtherAllowances DECIMAL(10,2),
    Deductions DECIMAL(10,2),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);
GO

INSERT INTO Salary VALUES
(1, 101, 40000, 10000, 4000, 3000, 2000),
(2, 102, 35000, 8000, 3500, 2500, 1500),
(3, 103, 45000, 12000, 4500, 4000, 3000),
(4, 104, 50000, 15000, 5000, 5000, 4000),
(5, 105, 30000, 7000, 3000, 2000, 1000),
(6, 106, 32000, 8000, 3200, 2500, 1200),
(7, 107, 42000, 11000, 4200, 3500, 2500),
(8, 108, 38000, 9000, 3800, 3000, 1800);
GO

-- Step 6: Payroll Table
CREATE TABLE Payroll (
    PayrollID INT PRIMARY KEY,
    EmployeeID INT,
    SalaryID INT,
    PayrollMonth VARCHAR(20),
    PayrollYear INT,
    GrossSalary DECIMAL(10,2),
    TotalDeductions DECIMAL(10,2),
    NetSalary DECIMAL(10,2),
    PaymentDate DATE,
    PaymentStatus VARCHAR(20),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (SalaryID) REFERENCES Salary(SalaryID)
);
GO

INSERT INTO Payroll VALUES
(1, 101, 1, 'December', 2026, 57000, 2000, 55000, '2026-12-05', 'Paid'),
(2, 102, 2, 'December', 2026, 49000, 1500, 47500, '2026-12-05', 'Paid'),
(3, 103, 3, 'December', 2026, 65500, 3000, 62500, NULL, 'Pending'),
(4, 104, 4, 'December', 2026, 75000, 4000, 71000, '2026-12-05', 'Paid'),
(5, 105, 5, 'December', 2026, 42000, 1000, 41000, NULL, 'Pending'),
(6, 106, 6, 'December', 2026, 45700, 1200, 44500, '2026-12-05', 'Paid'),
(7, 107, 7, 'December', 2026, 60700, 2500, 58200, '2026-12-05', 'Paid'),
(8, 108, 8, 'December', 2026, 53800, 1800, 52000, NULL, 'Pending');
GO

-- Verify Tables
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE = 'BASE TABLE';
GO

-- ====================================================================
-- PART 2: BUSINESS ANALYSIS QUERIES
-- ====================================================================

-- SECTION 1: EMPLOYEE AND DEPARTMENT ANALYSIS
-- 1.1 How many employees work in each department?
SELECT d.DepartmentName, COUNT(e.EmployeeID) AS TotalEmployees
FROM Department d
LEFT JOIN Employee e ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentName;

-- 1.2 Which department has the highest number of employees?
SELECT TOP 1 d.DepartmentName, COUNT(e.EmployeeID) AS TotalEmployees
FROM Department d
LEFT JOIN Employee e ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentName
ORDER BY TotalEmployees DESC;

-- 1.3 What is the distribution of employees by gender?
SELECT Gender, COUNT(EmployeeID) AS TotalEmployees
FROM Employee
GROUP BY Gender;

-- 1.4 Which employees joined most recently?
SELECT * FROM Employee
WHERE JoiningDate = (SELECT MAX(JoiningDate) FROM Employee);
GO

-- SECTION 2: SALARY ANALYSIS
-- 2.1 What is the average salary of employees?
SELECT 
    AVG(BasicSalary) AS AvgBasicSalary,
    AVG(BasicSalary + HRA + DA + OtherAllowances) AS AvgGrossSalary
FROM Salary;

-- 2.2 Who receives the highest and lowest basic salary?
SELECT e.EmployeeName, e.JobRole, s.BasicSalary, 'Highest Basic' AS SalaryType
FROM Employee e
JOIN Salary s ON e.EmployeeID = s.EmployeeID
WHERE s.BasicSalary = (SELECT MAX(BasicSalary) FROM Salary)
UNION ALL
SELECT e.EmployeeName, e.JobRole, s.BasicSalary, 'Lowest Basic' AS SalaryType
FROM Employee e
JOIN Salary s ON e.EmployeeID = s.EmployeeID
WHERE s.BasicSalary = (SELECT MIN(BasicSalary) FROM Salary);

-- 2.3 Which department has the highest salary expense?
SELECT TOP 1 d.DepartmentName, SUM(s.BasicSalary + s.HRA + s.DA + s.OtherAllowances) AS TotalSalaryExpense
FROM Department d
JOIN Employee e ON d.DepartmentID = e.DepartmentID
JOIN Salary s ON e.EmployeeID = s.EmployeeID
GROUP BY d.DepartmentName
ORDER BY TotalSalaryExpense DESC;

-- 2.4 How much does the company spend on allowances?
SELECT 
    SUM(HRA) AS TotalHRA,
    SUM(DA) AS TotalDA,
    SUM(OtherAllowances) AS TotalOtherAllowances,
    SUM(HRA + DA + OtherAllowances) AS TotalAllowanceExpense
FROM Salary;

-- 2.5 What is the average net salary?
SELECT AVG((BasicSalary + HRA + DA + OtherAllowances) - Deductions) AS AvgNetSalary
FROM Salary;
GO

-- SECTION 3: ATTENDANCE ANALYSIS
-- 3.1 Which employees have the highest attendance?
SELECT e.EmployeeID, e.EmployeeName, COUNT(a.AttendanceID) AS PresentDays
FROM Employee e
JOIN Attendance a ON e.EmployeeID = a.EmployeeID
WHERE a.Status = 'Present'
GROUP BY e.EmployeeID, e.EmployeeName
HAVING COUNT(a.AttendanceID) = (
    SELECT MAX(DaysCount)
    FROM (
        SELECT COUNT(AttendanceID) AS DaysCount
        FROM Attendance
        WHERE Status = 'Present'
        GROUP BY EmployeeID
    ) AS Sub
);

-- 3.2 How many employees were absent?
SELECT COUNT(DISTINCT EmployeeID) AS AbsentEmployeesCount
FROM Attendance
WHERE Status = 'Absent';

-- 3.3 What is the total working time of each employee?
SELECT e.EmployeeID, e.EmployeeName, SUM(a.WorkingHours) AS TotalWorkingHours
FROM Employee e
LEFT JOIN Attendance a ON e.EmployeeID = a.EmployeeID
GROUP BY e.EmployeeID, e.EmployeeName
ORDER BY TotalWorkingHours DESC;

-- 3.4 Which employees have taken leave?
SELECT DISTINCT e.EmployeeID, e.EmployeeName, a.AttendanceDate
FROM Employee e
JOIN Attendance a ON e.EmployeeID = a.EmployeeID
WHERE a.Status = 'Leave';

-- 3.5 What is the department-wise attendance summary?
SELECT 
    d.DepartmentName,
    SUM(CASE WHEN a.Status = 'Present' THEN 1 ELSE 0 END) AS PresentRecords,
    SUM(CASE WHEN a.Status = 'Absent' THEN 1 ELSE 0 END) AS AbsentRecords,
    SUM(CASE WHEN a.Status = 'Leave' THEN 1 ELSE 0 END) AS LeaveRecords,
    SUM(a.WorkingHours) AS TotalHours
FROM Department d
LEFT JOIN Employee e ON d.DepartmentID = e.DepartmentID
LEFT JOIN Attendance a ON e.EmployeeID = a.EmployeeID
GROUP BY d.DepartmentName;
GO

-- SECTION 4: PAYROLL AND PAYMENT ANALYSIS
-- 4.1 What is the total monthly payroll expense?
SELECT 
    SUM(GrossSalary) AS TotalGrossPayroll,
    SUM(NetSalary) AS TotalNetPayroll
FROM Payroll;

-- 4.2 How many employees have received their salary?
SELECT COUNT(EmployeeID) AS PaidEmployees
FROM Payroll
WHERE PaymentStatus = 'Paid';

-- 4.3 How many payments are pending?
SELECT COUNT(EmployeeID) AS PendingPayments
FROM Payroll
WHERE PaymentStatus = 'Pending';

-- 4.4 Which department has the highest net salary expense?
SELECT TOP 1 d.DepartmentName, SUM(p.NetSalary) AS DepartmentNetExpense
FROM Department d
JOIN Employee e ON d.DepartmentID = e.DepartmentID
JOIN Payroll p ON e.EmployeeID = p.EmployeeID
GROUP BY d.DepartmentName
ORDER BY DepartmentNetExpense DESC;

-- 4.5 What is the total deduction amount?
SELECT SUM(TotalDeductions) AS TotalDeductionsAmount
FROM Payroll;
GO

-- SECTION 5: EMPLOYEE PERFORMANCE THROUGH SALARY RANKING
-- 5.1 Who are the top five highest-paid employees?
SELECT TOP 5 e.EmployeeID, e.EmployeeName, d.DepartmentName, p.GrossSalary, p.NetSalary
FROM Employee e
JOIN Department d ON e.DepartmentID = d.DepartmentID
JOIN Payroll p ON e.EmployeeID = p.EmployeeID
ORDER BY p.NetSalary DESC;


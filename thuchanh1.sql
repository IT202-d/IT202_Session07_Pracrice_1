CREATE DATABASE IF NOT EXISTS Employees_management;
USE Employees_management;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50) NOT NULL,
    rating VARCHAR(20) NOT NULL
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    kpiScore INT NOT NULL,
    dept_id INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
INSERT INTO departments 
VALUES
(1, 'Sales', 'Excellent'),
(2, 'HR', 'Good');

INSERT INTO employees 
VALUES
(101, 'Nguyễn Văn Tuấn', '0901112233', 85, 1),
(102, 'Trần Mai Phương', '0912223344', 92, 1),
(103, 'Lê Hoàng Phúc', '0923334455', 75, 2),
(104, 'Phạm Hải Yến', '0934445566', 88, 2);

-- Bước 1: dùng Scalar Subquery:
SELECT emp_name, kpiScore
FROM employees
WHERE kpiScore > (SELECT AVG(kpiScore) FROM employees);

-- Bước 2: dùng column Subquery
SELECT *
FROM employees
WHERE dept_id IN (SELECT dept_id FROM departments WHERE rating = 'Excellent');

-- Bước 3: 
SELECT *
FROM (SELECT emp_name, phone FROM employees) AS EmployeeConcacts;



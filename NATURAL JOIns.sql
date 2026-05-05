CREATE TABLE departments (
    did INT PRIMARY KEY,
    dept VARCHAR(50),
    locat VARCHAR(50)
);
INSERT INTO departments VALUES
(1, 'HR', 'New York'),
(2, 'IT', 'California'),
(3, 'Finance', 'Chicago'),
(4, 'Marketing', 'New York');

CREATE TABLE employees (
    eid INT PRIMARY KEY,
    fname VARCHAR(50),
    did INT,
    salary INT
);

INSERT INTO employees VALUES
(101, 'Alice', 2, 85000),
(102, 'Bob', 1, 55000),
(103, 'Andrew', 2, 95000),
(104, 'Sophia', 3, 70000),
(105, 'Michael', 1, 62000),
(106, 'Ava', 4, 50000);

SELECT * FROM departments;
SELECT * FROM employees;
CREATE TABLE students (
    sid INT PRIMARY KEY,
    sname VARCHAR(50)
);
INSERT INTO students VALUES
(1, 'Ali'),
(2, 'Sara'),
(3, 'John'),
(4, 'Emma');

SELECT * FROM departments, employees WHERE departments.did=employees.did;
SELECT * FROM departments NATURAL JOIN employees;

--Retrieve employee names along with their department names using NATURAL JOIN
SELECT fname,dept from departments NATURAL JOIN employees;
--Show all employees working in the "IT" department using NATURAL JOIN.
SELECT * FROM employees NATURAL JOIN departments WHERE dept='IT';
--Count how many employees belong to each department after a NATURAL JOIN.
SELECT COUNT(eid),dept FROM employees NATURAL JOIN departments GROUP BY dept;
--Find the average salary per department using NATURAL JOIN.
SELECT ROUND(AVG(salary)),dept FROM employees NATURAL JOIN departments GROUP BY dept;
--Show the top 3 highest-paid employees with department names.
SElECT * FROM employees NATURAL JOIN departments ORDER BY salary DESC LIMIT 3;
--Show employees in departments located in "New York".
SELECT *FROM employees NATURAL JOIN departments WHERE locat='New York';




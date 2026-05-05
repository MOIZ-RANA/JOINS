SELECT * FROM employees;
SELECT MIN(salary),MAX(salary) FROM employees;
SELECT * FROM employees WHERE LENGTH(lname)=4;

FIND number of employees in eacjh department
SELECT dept,COUNT(*) FROM employees GROUP BY dept; 

FIND total salary paying in loan department
SELECT SUM(salary) FROM employees WHERE dept='IT';

SELECT * FROM employees;
ALTER TABLE employees 
ADD COLUMN mob VARCHAR(15) CHECK(LENGTH(mob)>=10);
ALTER TABLE employees
DROP CONSTRAINT employees_mob_check;

ALTER TABLE employees 
DROP COLUMN mob;

SELECT 
CASE 
	WHEN salary>55000 THEN 'HIGH'
	WHEN salary BETWEEN 48000 AND 55000 THEN 'MID'
ELSE 'LOW'
END AS sal_cat, COUNT(id)
	FROM employees GROUP BY sal_cat;
	
SELECT fname,salary,
CASE 
WHEN salary>0 THEN ROUND(salary* 0.10)
END AS bomus
FROM employees;

SELECT fname,salary from employees GROUP BY sal_cat;

SELECT * FROM employees;



CREATE TABLE sales(
	salesid INT PRIMARY KEY,
	salesperson VARCHAR(20),
	region VARCHAR(20),
	amount INT
);

INSERT INTO sales VALUES
(1, 'Ali', 'North', 1200),
(2, 'Sara', 'South', 800),
(3, 'John', 'North', 1500),
(4, 'Emma', 'East', 2000),
(5, 'Ali', 'North', 900),
(6, 'Sara', 'South', 1100);

SELECT * FROM sales;
--FIND OUT THE TOTAL AMOUNT BASED ON each region
SELECT region,SUM(amount) FROM sales GROUP BY region;



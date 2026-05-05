CREATE TABLE customers (
    cid INT PRIMARY KEY,
    cname VARCHAR(50),
    city VARCHAR(50)
);
INSERT INTO customers VALUES
(1, 'Ali', 'New York'),
(2, 'Sara', 'California'),
(3, 'John', 'Texas'),
(4, 'Emma', 'Chicago');

CREATE TABLE orders (
    oid INT PRIMARY KEY,
    cid INT,
    product VARCHAR(50),
    amount INT,
	FOREIGN KEY (cid)
       REFERENCES customers(cid)
);
DROP TABLE orders;

SELECT * FROM orders;
INSERT INTO orders VALUES
(101, 1, 'Laptop', 1200),
(102, 1, 'Phone', 800),
(103, 3, 'Tablet', 600);
--Show all customers with their orders.
SELECT * FROM customers 
LEFT JOIN orders ON customers.cid=orders.cid;
--Show customer names and products ordered.
SELECT cname,product
FROM customers LEFT JOIN orders
ON customers.cid=orders.cid;

--Show all customers even if they have no orders.
SELECT cname,product
FROM customers LEFT JOIN orders
ON customers.cid=orders.cid WHERE product is NULL;

--Display customers with their order amounts.
SELECT cname,SUM(amount) AS order_amount FROM customers 
LEFT JOIN orders ON customers.cid=orders.cid GROUP BY cname;

--Show customers from California with their orders.
SELECT cname,city,product
FROM customers LEFT JOIN orders
ON customers.cid=orders.cid WHERE city='California';
--count customers who have not placed any orders.
SELECT COUNT(customers.cid) AS customers_without_orders
FROM customers 
LEFT JOIN orders 
ON customers.cid = orders.cid
WHERE oid IS NULL;

--Show customers with more than 1 order
SELECT cname,COUNT(oid)
FROM customers 
LEFT JOIN orders 
ON customers.cid = orders.cid
GROUP BY cname
HAVING COUNT(oid)>1;
--Calculate total spending per customer
SELECT 
    c.cname, 
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o ON c.cid = o.cid
GROUP BY c.cname;









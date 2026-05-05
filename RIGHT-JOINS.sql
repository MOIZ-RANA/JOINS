CREATE TABLE customers(
	cid INT PRIMARY KEY,
	cname VARCHAR(20),
	city VARCHAR(20)
);
INSERT INTO customers
VALUES 
(1,'Ali','New York'),
(2,'Sara','California'),
(3,'John','Texas');

CREATE TABLE orders(
	oid INT PRIMARY KEY,
	cid INT,
	product VARCHAR(20),
	amount INT,
	FOREIGN KEY(cid)
	REFERENCES customers(cid)
);
SELECT * FROM orders;
INSERT INTO orders(oid,cid,product,amount) VALUES
(101,1,'Laptop',1200),
(102,1,'Phone',800),
(103,2,'Tablet',600),
(104,3,'Keyboard',200);
SELECT * FROM customers 
RIGHT JOIN orders 
ON customers.cid=orders.cid;





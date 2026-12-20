SELECT *
FROM Customers;

SELECT * 
FROM Orders;
GO

SELECT 
	c.CustomerID,
	c.FirstName,
	o.order_id,
	o.amount
FROM Customers c
INNER JOIN Orders o
ON o.order_id=c.CustomerID;
GO
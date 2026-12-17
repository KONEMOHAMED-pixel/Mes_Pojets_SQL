--Insérer des données dans la table Orders :
INSERT INTO Orders (customer_id, order_date) VALUES
(1, '20261214'),
(2, '20261215'),
(3, '20261216'),
(4, '20261217');
GO

SELECT Customers.CustomerID, Customers.FirstName, Orders.order_id
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.customer_id;
GO

--LEFT JOIN :
SELECT Customers.CustomerID,Customers.FirstName, Orders.Order_id
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.customer_id;
GO

--RIGHT JOIN : 
SELECT Orders.order_id, Orders.amount,Customers.FirstName
FROM Orders
RIGHT JOIN Customers
ON Orders.customer_id = Customers.CustomerID;
GO

--FULL JOIN :
SELECT Customers.CustomerID, Customers.FirstName, Orders.order_id
FROM Customers
FULL OUTER JOIN Orders
ON Customers.CustomerID = Orders.customer_id;
GO

--CROSS JOIN : 
SELECT Employees2.FirstName, Department.Label
FROM Employees2
CROSS JOIN Department;
GO

SELECT * FROM Employees2;
GO

--Trouver les employés et leurs responsables : 
SELECT e1.Manager_Name AS employe, e2.Manager_Name 
FROM Employees2 e1 INNER JOIN Employees2 e2 ON e1.EmployeeID = e2.EmployeeID;
GO

--Récupérer le total des ventes pour chaque client :
SELECT Customers.FirstName, SUM(Orders.amount) AS total_sales
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.customer_id
GROUP BY Customers.FirstName;
GO

--Employés et services :
SELECT Employees2.FirstName, Department.Label
FROM Employees2
INNER JOIN Department
ON Employees2.Department = Department.Label;
GO

SELECT * FROM Department;
GO

SELECT * FROM Employees2;
GO

--Modifier les labels de la table Department :
UPDATE Department 
SET Label = CASE Num_S
	WHEN 1 THEN 'Maintenance'
	WHEN 2 THEN 'Production'
	WHEN 3 THEN 'Quality'
END
WHERE Num_S IN (1, 2, 3);
GO

SELECT * FROM Products;
GO

SELECT * FROM Orders;
GO

--Ajouter la colonne product_id à la table Orders :
ALTER TABLE Orders ADD product_id INT;
GO

--Ajouter des données dans la colonne product_id :
UPDATE Orders
SET product_id = CASE  order_id
	WHEN 1 THEN 6
	WHEN 2 THEN 1
	WHEN 3 THEN 5
	WHEN 4 THEN 2
END 
WHERE order_id IN(1, 2, 3,4);
GO

--Produits sans commande : 
SELECT products.product_name 
FROM products
LEFT JOIN Orders
ON products.product_id = Orders.product_id
WHERE Orders.product_id IS NULL;
GO

--Eemples d'alias : 
SELECT c.FirstName AS Customer_name, o.order_id AS order_number
FROM Customers c
INNER JOIN orders o
ON c.CustomerID = o.customer_id;
GO

SELECT e.FirstName NAME, d.label DNAME
FROM Employees2 e NATURAL JOIN Departments d;

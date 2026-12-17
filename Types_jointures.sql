--Insérer des données dans la table Orders :
INSERT INTO Orders (customer_id, order_date) VALUES
(1, '20261214'),
(2, '20261215'),
(3, '20261216'),
(4, '20261217');
GO

--INNER JOIN
SELECT Customers.CustomerID, Customers.FirstName, Orders.order_id
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.customer_id;
GO

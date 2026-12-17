CREATE TABLE Orders (
	order_id INT IDENTITY(1, 1) PRIMARY KEY,
	customer_id INT NOT NULL,
	order_date DATE NOT NULL,
	CONSTRAINT FK_Orders_Customers FOREIGN KEY (customer_id) REFERENCES Customers(CustomerID)
);
GO

--Ajouter la colonne amount sur le tableau Orders :
ALTER TABLE Orders ADD amount DECIMAL(12, 2) NULL;
GO

--Modifier la colonne amount : 
UPDATE Orders
SET amount = CASE order_id
	WHEN 1 THEN 12500.00
	WHEN 2 THEN 18000.00
	WHEN 3 THEN  7500.00
	WHEN 4 THEN 24000.00
END
WHERE order_id IN (1, 2, 3, 4);
GO

SELECT * FROM Department;
GO

--Ajouter la colonne Manager_Name dans Emplyees2 :
ALTER TABLE Employees2 ADD Manager_Name NVARCHAR(255) NULL;
GO

--Insérer des données dans la colonne Manager_Name :
UPDATE e
SET Manager_Name = v.Manager_Name
OUTPUT inserted.EmployeeID, inserted.Manager_Name
FROM Employees2 AS e
INNER JOIN ( VALUES
	(1, N'Aicha Koné'),
	(2, N'Koffi Yao'),
	(3, N'Mariam Coulibaly'),
	(4, N'Issa Traoré'),
	(5, N'Aminata Bamba'),
	(6, N'Yacouba Ouattara'),
	(7, N'Fatou Diabaté'),
	(8, N'Sékou Touré'),
	(9, N'Adjoua Kouassi'),
	(10, N'Abdoulaye Diallo')
) AS v(employee_id, Manager_Name)
ON e.EmployeeID = v.employee_id;
GO

SELECT Name, Salary
FROM Employee
ORDER BY Salary;
GO

SELECT Name, Salary
FROM Employee
ORDER BY Salary DESC;
GO

SELECT * FROM employee;
GO

SELECT Name, department, Salary
FROM Employee
ORDER BY department ASC, Salary DESC;
GO

SELECT Name, Salary
FROM Employee
ORDER BY 2 DESC;
GO

/* Insertion de lignes dans le tableau Employees2 */
INSERT INTO Employees2 VALUES
(N'Aicha', N'Koné', 320000.00, N'Maintenance', N'Automation Technician'),
(N'Koffi', N'Yao', 280000.00, N'Production', N'Production Technician'),
(N'Mariam', N'Coulibaly', 350000.00, N'Quality', N'Quality Analyst'),
(N'Issa', N'Traoré', 300000.00, N'Logistics ', N'Logistics Coordinator');
GO

--Tri par alias : Récupérer les noms complets des employés et trier par alias
SELECT CONCAT(FirstName, ' ', LastName) AS full_name, salary
FROM Employees2
ORDER BY full_name ASC;
GO

--Inserer une ligne avec Salary = NULL dans la table Employees3 :
INSERT INTO Employees3 (FirstName, LastName, Department, Position) VALUES
(N'Aminata', N'Diallo', N'Maintenance', N'Electrical Technician'),
(N'Yacouba', N'Ouattara', N'Quality', N'Quality Inspector');
GO

--Inserer de nouvelles lignes dans la table Employees3 :
INSERT INTO Employees3  VALUES
(N'Aminata', N'Bamba', 340000.00, N'IT', N'Data Analyst'),
(N'Fatou', N'Diabaté', 295000.00, N'Logistics', N'Inventory Coordinator');
GO

--Trier avec ORDER BY en placant les valeurs NULL avec ordre croissant : 
SELECT CONCAT(FirstName, ' ',LastName) AS fullName,Salary
FROM Employees3
ORDER BY Salary ASC;
GO

--Trier avec ORDER BY en placant les valeurs NULL avec ordre décroissant : 
SELECT CONCAT(FirstName, ' ',LastName) AS fullName,Salary
FROM Employees3
ORDER BY Salary DESC;
GO

-- Récupérer les 5 employés les mieux payés :
SELECT TOP(3) CONCAT(FirstName, ' ',LastName) AS fullName, Salary
FROM Employees2
WHERE Salary IS NOT NULL
ORDER BY Salary DESC;
GO

--Lister tous les produits triés par catégorie(ordre croissant) et par prix(ordre décroissant) :
SELECT product_name, category, price
FROM products
ORDER BY category ASC, price DESC;
GO

--Afficher les noms et les notes des élèves, triés par ordre alphabétique :
SELECT name, score
FROM students
ORDER BY name ASC;
GO

--Variables de substitution
DECLARE @last_name NVARCHAR(50) = N'Koné';
DECLARE @empno INT = 2;

SELECT EmployeeID, LastName, Salary
FROM Employees2
WHERE LastName = @last_name
OR EmployeeID = @empno;
GO

--GROUP BY : Nombre d'employés par departement
SELECT department, COUNT(*) AS total_employees
FROM Employees2
GROUP BY Department;
GO

--Récupérer le total des ventes pour chaque produit :
SELECT ProductName, SUM(TotalAmount) AS total_sales
FROM sales_data
GROUP BY ProductName;
GO

INSERT INTO Employees2 VALUES
(N'Aminata', N'Diabaté', 295000.00, N'Logistics ', N'Logistics Coordinator'),
(N'Yacouba', N'Ouattara', 500000.00, N'Maintenance ', N'Electrical Technician'),
(N'MOHAMED', N'KONE', 300000.00, N'Logistics ', N'Data Analyst');
GO

--Récupérer le salaire ma par département :
SELECT Department, MAX(Salary) AS highest_salary
FROM Employees2
GROUP BY Department;
GO

SELECT Department, Position, COUNT(*) AS total_employees
FROM Employees2
GROUP BY Department, Position;
GO

SELECT ProductName, SUM(TotalAmount) AS total_sales
FROM sales_data
WHERE TotalAmount >1000
GROUP BY ProductName;
GO

SELECT Department, COUNT(*) AS total_employees
FROM Employees2
GROUP BY Department
HAVING COUNT(*) >1;
GO

SELECT Department AS dept, SUM(Salary) AS total_salary
FROM Employees2
GROUP BY Department;
GO

SELECT Department, COUNT(*) AS total_employees
FROM Employees2
GROUP BY Department
ORDER BY total_employees DESC;
GO

/* Exemples concrets
1_Prix moyen par catégorie */

SELECT ProductName, AVG(TotalAmount) AS average_price
FROM sales_data
GROUP BY ProductName;
GO

--Compter le nombre de commandes passées par chaque client :
SELECT CustomerID, COUNT(CreateAt) AS total_orders
FROM Customers
GROUP BY CustomerID;
GO

SELECT * FROM Customers;
GO


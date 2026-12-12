CREATE DATABASE Exercice1;
GO

CREATE TABLE Employees (
	EmployeeID INT PRIMARY KEY,
	FirstName VARCHAR(50),
	LastName VARCHAR(50),
	Departement VARCHAR(50),
	Salary DECIMAL(10,2)
);
GO

SELECT * FROM Employees;
GO

ALTER TABLE Employees ADD DateOfBirth DATE;
GO

ALTER TABLE Employees ADD Country VARCHAR(50);
GO

--Modifier le type de données d'une colonne
ALTER TABLE Employees ALTER COLUMN  Salary DECIMAL(12,2);
GO

/* Supprimer diffinitivemet les objets de base de données 

*/

DROP TABLE Employees;
GO

CREATE TABLE Customers (
	Customer_ID INT PRIMARY KEY,
	FirstName VARCHAR(50) NOT NULL,
	LastName VARCHAR(50) NOT NULL,
	Email VARCHAR(100) UNIQUE,
	Address VARCHAR(255)
);
GO

SELECT * FROM Customers;
GO

TRUNCATE TABLE Customers;
GO

--COMMENT sur les objets de base de données
EXEC sys.sp_addextendedproperty
	@name = N'Table des clients',
	@value = N'Informations des clients',
	@level0type = N'SCHEMA', @level0name = N'dbo',
	@level1type = N'TABLE', @level1name = N'Customers';
GO


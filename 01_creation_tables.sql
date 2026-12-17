CREATE TABLE students (
	student_id INT IDENTITY(1, 1) PRIMARY KEY,
	name NVARCHAR(100) NOT NULL,
	subject NVARCHAR(80) NOT NULL,
	score DECIMAL(5, 2) NOT NULL CHECK (score BETWEEN 0 AND 100)
);
GO

CREATE TABLE products (
	product_id INT IDENTITY(1, 1) PRIMARY KEY,
	product_name NVARCHAR(120) NOT NULL,
	category NVARCHAR(80) NOT NULL,
	price DECIMAL(12, 2) NOT NULL CHECK (price >=0),
	stock INT NOT NULL DEFAULT(0) CHECK (stock >=0)
);
GO

ALTER TABLE products ADD description NVARCHAR(255) NULL;
GO

CREATE TABLE Employees2 (
	EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
	FirstName NVARCHAR(50) NOT NULL,
	LastName NVARCHAR(50) NOT NULL,
	Salary DECIMAL(12, 2) NOT NULL CHECK (Salary >=0 ),
	Department NVARCHAR(100) NOT NULL,
	Position NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE Employees3 (
	EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
	FirstName NVARCHAR(50) NOT NULL,
	LastName NVARCHAR(50) NOT NULL,
	Salary DECIMAL(12, 2) NULL,
	Department NVARCHAR(100) NULL,
	Position NVARCHAR(100) NULL
);
GO

/* Insérer des données dans la table products
 */
 INSERT INTO products VALUES
 (N'Capteur DHT11', N'Capteurs', 2500.00, 15, N'Mesure la température et l''humidité'),
 (N'Capteur HC-SR04', N'Capteurs', 3000.00, 0, N'Mesure la distance par ultrasons'),
 (N'Arduino Mega', N'Cartes électroniques', 18000.00, 8, N'Carte pour prototypage'),
 (N'ESP32', N'Cartes électroniques', 7500.00, 12, N'Carte avec wifi et Bluetooth');
 GO

CREATE TABLE sales_data (
	SaleID INT IDENTITY(1, 1) PRIMARY KEY,
	SaleDate DATE NOT NULL,
	ProductName NVARCHAR(100) NOT NULL,
	Quantity INT NOT NULL CHECK (Quantity > 0),
	UnitPrice DECIMAL(12, 2) NOT NULL CHECK (UnitPrice >=0),
	TotalAmount AS (Quantity * UnitPrice)
);
GO

--Insérer des données dans la table sales_data :
INSERT INTO sales_data VALUES
('20261214', N'Capteur DHT11', 3,2500.00),
('20261214', N'Arduino Mega', 1,18000.00),
('20261215', N'ESP32', 2,7500.00),
('20261215', N'Cabe USB-C', 4,2000.00),
('20261216', N'Capteur DHT11', 2,2500.00);
GO

--Ajouter une colonne à la table sales_data :
ALTER TABLE sales_data ADD region VARCHAR(50) NULL;
GO

SELECT * FROM sales_data; 
GO

--Ajouter des valeurs à la colonne region:
UPDATE sales_data
SET region = N'Grands-Ponts'
WHERE SaleID=1;

UPDATE sales_data
SET region = N'Sud-Comoé'
WHERE SaleID=2;

UPDATE sales_data
SET region = N'Poro'
WHERE SaleID=3;

UPDATE sales_data
SET region = N'San-Pédro'
WHERE SaleID=4;

UPDATE sales_data
SET region = N'Grands-Ponts'
WHERE SaleID=5;
GO

--Récupérer le chiffre d'affaires total regroupé par region :
SELECT region, SUM(TotalAmount) AS total_revenue
FROM sales_data
GROUP BY region;
GO
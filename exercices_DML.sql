CREATE DATABASE Exercices_BD;
GO

CREATE TABLE Enrollment (
	StudentID INT,
	CourseID INT,
	EnrollmentDate DATE,
	PRIMARY KEY (StudentID, CourseID)
);
GO

INSERT INTO Enrollment VALUES (1, 5, '20260526');
GO

SELECT * FROM Enrollment;
GO

ALTER TABLE Enrollment ADD CONSTRAINT ct_Defaut DEFAULT (SYSDATETIME()) FOR EnrollmentDate;
GO

INSERT INTO Enrollment (CourseID,StudentID) VALUES (2, 1);
GO

CREATE TABLE Customers (
	CustomerID INT IDENTITY(1,1) PRIMARY KEY,
	FirstName NVARCHAR(50) NOT NULL,
	LastName NVARCHAR(50) NOT NULL,
	City NVARCHAR(100) NOT NULL,
	Age TINYINT NULL,
	Email NVARCHAR(254) NULL,
	Phone VARCHAR(25) NULL,
	Address NVARCHAR(200) NULL,
	CreateAt DATETIME2(0) NOT NULL
		CONSTRAINT DF_Customers_CreatedAt DEFAULT (SYSDATETIME()),

	CONSTRAINT CK_Customers_Age CHECK (Age BETWEEN 0 AND 120)
);
GO

SELECT * FROM Customers;
GO

INSERT INTO Customers (FirstName, LastName, city, age) VALUES
('Rebecca', 'Armand', 'Saint-Didier-des-Bois', 24),
('Aimee', 'Hebert', 'Marigny-le-Chatel', 36),
('Marielle', 'Ribeiro', 'Mailieres', 27),
('Hilaire', 'Savary', 'Conie-Molitard', 58);
GO

CREATE TABLE client (
	Client_id INT PRIMARY KEY,
	Client_name VARCHAR(255),
	Street VARCHAR(255),
	City VARCHAR(50),
	Postal_code REAL,
	Country VARCHAR(50)
);
GO

INSERT INTO client VALUES
(1,N'Chantal',N'12 Avennue du Petit Trianon',N'Puteaux',92800,N'France'),
(2,N'Pierre',N'18 Rue de l''Allier',N'Ponthion',51300,N'France'),
(3,N'Romain',N'Chemin du Chiron',N'Trévérien',35190,N'France');
GO

SELECT * FROM client;
GO

UPDATE client
SET Street = N'49 Rue Ameline',
	city = N'Saint-Eustache-la-Foret',
	Postal_code = 76210
WHERE Client_id = 2;
GO

UPDATE client
SET country = N'Cote d''ivoire';
GO

DELETE FROM client
WHERE Client_id = 1;
GO

CREATE TABLE users (
	id INT PRIMARY KEY,
	name VARCHAR(50),
	first_name VARCHAR(50),
	registration_date DATE
);
GO

INSERT INTO users VALUES
(1, 'Bazin', 'Daniel', '20120213'),
(2, 'Favre', 'Constantin', '20120403'),
(3, 'Clerc', 'Guillaume', '20120412'),
(4, 'Richard', 'Rosemonde', '20120624'),
(5, 'Martin', 'Natalie', '20120702');
GO

SELECT * FROM users;
GO

DELETE FROM users
WHERE id=1;
GO

DELETE FROM users
WHERE registration_date < '20120410';
GO

DELETE FROM users;
GO


INSERT INTO users (id, name, registration_date) VALUES
(3, N'Koné','20260302'),
(6, N'Daniel','20231208');
GO

TRUNCATE TABLE users;
GO

SELECT Client_name 
FROM client;
GO

SELECT * 
FROM Customers;
GO

SELECT City AS C 
FROM Customers;
GO

SELECT e.name, e.first_name
FROM users AS e 
WHERE e.registration_date > '20120402';
GO
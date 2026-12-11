/* Contraintes du langage de définition des données */

--1. Introduction aux contraintes

/* 2.1. NOT NULL Constraint

_Ensures that a column cannot have a NULL value.
_Useful for fields where data is always required (e.g., IDs or names) */

CREATE TABLE Employees (
	EmployeeID INT NOT NULL,
	Name VARCHAR(50) NOT NULL,
	Email VARCHAR(100) 
	);
GO

SELECT * FROM Employees;
GO

--2.2. UNIQUE Constraint
/* Ensures all values in a column are unique, preventing duplicate entries.*/

CREATE TABLE Users(
	UserID INT PRIMARY KEY,
	Username VARCHAR(50) UNIQUE,
	Email VARCHAR(100)
	);
GO

SELECT * FROM Users;
GO

/* 2.3. CONTRAINTE DE CLÉ PRIMAIRE

_Combine les contraintes NOT NULL et UNIQUE.
_Garantit qu’une colonne (ou un ensemble de colonnes) identifie de manière unique chaque enregistrement dans un tableau.
_Une table ne peut avoir qu’une seule clé primaire. */

CREATE TABLE Products(
	ProductID INT PRIMARY KEY,
	ProductName VARCHAR(50) NOT NULL
);
GO

SELECT * FROM Products;
GO

/* 2.4.Contrainte de clé étrangère

_Etablit une relation entre deux tables en liant la colonne de l'une à la clé primaire de l'autre.
_Contribue au maintien de l'intégrité référentielle.
*/

CREATE TABLE Customers2 (
	CustomerID INT PRIMARY KEY,
	FirstName VARCHAR(50) NOT NULL,
	LastName VARCHAR(50) NOT NULL,
	Email VARCHAR(100) UNIQUE,
	Adress VARCHAR(255)
);
GO

CREATE TABLE Orders2 (
	Order2ID INT PRIMARY KEY,
	CustomerID INT,
	FOREIGN KEY (CustomerID) REFERENCES Customers2(CustomerID)
);
GO

SELECT * FROM Orders2;
GO

/* 2.5.Vérifier la contrainte
_Valide les données en fonction d'une condition ou d'une expression logique.
*/

CREATE TABLE Accounts (
	AccountID INT PRIMARY KEY,
	Balance DECIMAL(10, 2) CHECK (Balance >=0)
);
GO

SELECT * FROM Accounts;
GO

/* 2.6.Contrainte par défaut 
_Fournit une valeur par défaut pour une colonne lorsqu'aucune valeur n'est spécifié lors de l'insertion des données.
*/

CREATE TABLE Employees2 (
	EmployeeID INT PRIMARY KEY,
	Name VARCHAR(50),
	StartDate DATE DEFAULT GETDATE()
);
GO

SELECT * FROM Employees2;
GO

/* 2.7.Clé composite 
_Une clé primaire composée de deux colonnes ou plus permettant d'identifier un enregistrement de manière unique.
*/

CREATE TABLE Enrollment (
	StudentID INT,
	CourseID INT,
	EnrollmentDate DATE,
	PRIMARY KEY (StudentID, CourseID)
);
GO

SELECT * FROM Enrollment;
GO

/* Gestion des contraintes
Ajout de contraintes aux tables existantes

3.1.Ajouter une colonne avec une contrainte
*/

ALTER TABLE Employees ADD PhoneNumber  VARCHAR(15) UNIQUE;
GO

SELECT * FROM Employees;
GO

/* 3.2.Ajouter une contrainte de clé étrangère 
*/

ALTER TABLE Orders2 ADD CONSTRAINT fk_Customer FOREIGN KEY (CustomerID) REFERENCES Customers2(CustomerID);
GO

SELECT * FROM Orders2;
GO

/* 4.Suppression des contraintes

4.1.Supprimer une contrainte spécifique

Pour pouvoir supprimer facilement une contrainte il est préférable de lui attribuer un nom lors de la création de la table.
*/

CREATE TABLE Accounts2 (
	AccountID INT PRIMARY KEY,
	Balance DECIMAL(10, 2), 
	CONSTRAINT chk_Balance CHECK (Balance >=0)
);



ALTER TABLE Accounts2 DROP CONSTRAINT chk_Balance;
GO

CREATE TABLE Accounts2 (
	AccountID INT PRIMARY KEY,
	Balance DECIMAL(10, 2) 
	CONSTRAINT chk_Balance CHECK (Balance >=0)
);
GO

SELECT * FROM Accounts2;
GO 

/* 4.2.Supprimer une clé primaire 

Pour déclarer la contrainte d'une clé primaire : 

CREATE TABLE Products2(
	ProductID INT NOT NULL,
	ProductName VARCHAR(50) NOT NULL,
	CONSTRAINT pk_ProductID PRIMARY KEY (ProductID)
);
*/

CREATE TABLE Products2(
	ProductID INT NOT NULL,
	ProductName VARCHAR(50) NOT NULL,
	CONSTRAINT pk_ProductID PRIMARY KEY (ProductID)
);
GO

ALTER TABLE Products2 DROP CONSTRAINT pk_ProductID;
GO

SELECT * FROM Products2;
GO

/* 5.Importance des containtes 
_Assure l’intégrité des données : Empêche toute saisie de données invalide.
_Applique les relations : Maintient les liens entre les tables associées.
_Simplifie la validation : transcharge la validation des données de l’application vers la base de données.
_Améliore la cohérence des données : Minimise la redondance et les erreurs des données.
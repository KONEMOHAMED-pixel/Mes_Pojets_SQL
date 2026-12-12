CREATE TABLE Employees (
	EmployeeID INT NOT NULL,
	Name VARCHAR(50) NOT NULL,
	Email VARCHAR(100)
);
GO

CREATE TABLE Users (
	UserID INT PRIMARY KEY,
	Username VARCHAR(50) UNIQUE,
	Email VARCHAR(100)
);
GO

CREATE TABLE Products (
	ProductsID INT PRIMARY KEY,
	ProductName VARCHAR(50)NOT NULL
);
GO

CREATE TABLE Customers2 ( 
	CustomerID INT PRIMARY KEY,
	FirstName NVARCHAR(50) NOT NULL,
	Email NVARCHAR(255) NULL
);
GO

CREATE TABLE Orders (
	OrderID INT PRIMARY KEY,
	CustomerID INT,
	FOREIGN KEY (CustomerID) REFERENCES Customers2(CustomerID)
);
GO

CREATE TABLE Accounts (
	AccountID INT PRIMARY KEY,
	Balance DECIMAL(10, 2) CHECK (Balance >=0)
);
GO

CREATE TABLE Employees2 (
	EmployeeID INT PRIMARY KEY,
	Name VARCHAR(50),
	StartDate DATE DEFAULT GETDATE()
);
GO

CREATE TABLE Enrollment (
	StudentID INT,
	CourseID INT,
	EnrollmentDate DATE,
	PRIMARY KEY (StudentID, CourseID)
);
GO

ALTER TABLE Employees ADD PhoneNumber VARCHAR(15) UNIQUE;
GO

CREATE TABLE Orders2 (
	OrderID INT PRIMARY KEY,
	CustomerID INT
);
GO

ALTER TABLE Orders2 ADD CONSTRAINT fk_Customer FOREIGN KEY (CustomerID) REFERENCES Customers2(CustomerID);
GO

CREATE TABLE Accounts2 (
	AccountID INT PRIMARY KEY,
	Balance DECIMAL(10, 2)
);
GO

ALTER TABLE Accounts2 ADD CONSTRAINT chk_Balance CHECK (Balance >=0);
GO

ALTER TABLE Accounts2 DROP CONSTRAINT chk_Balance;
GO

CREATE TABLE Products2 (
	ProductID INT,
	ProductName VARCHAR(50)NOT NULL,
	CONSTRAINT pk_ProductID PRIMARY KEY(ProductID)
);
GO

ALTER TABLE Products2 DROP CONSTRAINT pk_ProductID;
GO
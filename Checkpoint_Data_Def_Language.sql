CREATE TABLE Departments (
	Num_S INT PRIMARY KEY,
	Label VARCHAR(255),
	Manager_Name VARCHAR(255)
);
GO

CREATE TABLE Employees (
	Num_E INT PRIMARY KEY,
	Name VARCHAR(255),
	Position VARCHAR(255),
	Salary DECIMAL(10,2),
	Num_S INT,
	FOREIGN KEY (Num_S) REFERENCES Departments(Num_S)
);
GO

CREATE TABLE Projects (
	Num_P INT PRIMARY KEY,
	Title VARCHAR(255),
	Start_Date DATE,
	End_Date DATE,
	Num_S INT,
	FOREIGN KEY (Num_S) REFERENCES Departments(Num_S)
);
GO

CREATE TABLE Employee_Project (
	Num_E INT,
	Num_P INT,
	Role VARCHAR(255),
	FOREIGN KEY (Num_E) REFERENCES Employees(Num_E),
	FOREIGN KEY (Num_P) REFERENCES Projects(Num_P)
);
GO

SELECT * FROM Employee_Project;
GO
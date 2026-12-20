CREATE TABLE Department (
	Num_S INT PRIMARY KEY,
	Label VARCHAR(50),
	Manager_Name VARCHAR(255)
);
GO

CREATE TABLE Employee (
	Num_E INT PRIMARY KEY,
	Name VARCHAR(50),
	Position VARCHAR(50),
	Salary DECIMAL(12, 2),
	Department_Num_S INT
);
GO

CREATE TABLE Project (
	Num_P INT PRIMARY KEY,
	Title VARCHAR(255),
	Start_Date DATE,
	End_Date DATE,
	Department_Num_S INT
);
GO

CREATE TABLE Employee_Project (
	Employee_Num_E INT,
	Project_Num_P INT,
	Role VARCHAR(255)
	PRIMARY KEY (Employee_Num_E, Project_Num_P)
);
GO

INSERT INTO Department VALUES
(1,'IT','Alice Johnson'),
(2,'HR','Bob Smith'),
(3,'Marketing','Clara Bennett');
GO

INSERT INTO Employee VALUES
(101,'John Doe','Developper',60000.00,1),
(102,'Jane Smith','Analyst',55000.00,2),
(103,'Mike Brown','Designer',50000.00,3),
(104,'Sarah Johnson','Data Scientist',70000.00,1),
(105,'Emma Wilson','HR Specialist',52000.00,2);
GO

INSERT INTO Project VALUES
(201,'Website Redesign','20240105','20240901',1),
(202,'Employee Onboarding','20240301','20240901',2),
(203,'Market Research','20240201','20240731',3),
(204,'IT Infrastructure Setup','20240401','20241231',1);
GO

INSERT INTO Employee_Project VALUES
(101,201,'Frontend Developper'),
(104,201,'Backend Developper'),
(102,202,'Trainer'),
(105,202,'Coordinator'),
(103,203,'Research Lead'),
(101,204,'Network Specialist');
GO

SELECT * FROM Project;
GO

SELECT * FROM Employee_Project;
GO

SELECT * FROM Employee;
GO

--Modifier Num_E pour KONE MOHAMED dans la table Employee :
UPDATE Employee 
SET Num_E = 106, Position='Developper', Department_Num_S=1
WHERE Num_E=5;
GO

--Ajouter les données de KONE MOHAMED dans Employee_Project : 
INSERT INTO Employee_Project VALUES
(106, 201, N'Développeur Full Stack');
GO

--Récupérer  les noms des employés : 
SELECT ep.Employee_Num_E, e.name, 
/*On utilise un agréga : un calcul : 
*/
COUNT(*) AS number_project
--On récupère Employee_Num_E dans la table Employee_Project : 
FROM Employee_Project ep
/* Utiliser un INNER JOIN car on veut filtrer on ne garde pas tous les employés
mais seulement ceux ayants plusieurs projets. */
INNER JOIN Employee e
ON e.Num_E = ep.Employee_Num_E
--Regrouper en fonction des employés car on affiche le nombre de projet par employee
GROUP BY ep.Employee_Num_E, e.name 
/*Utiiser HAVING après les clculs pour vérifier que les employés choisi 
ont au-moins 2 projets : */
HAVING COUNT(*)>=2; 
GO

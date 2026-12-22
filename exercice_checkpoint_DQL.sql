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

CREATE TABLE Employee4 (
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

INSERT INTO Employee4 VALUES
(101,'John Doe','Developper',60000.00,1),
(102,'Jane Smith','Analyst',55000.00,2),
(103,'Mike Brown','Designer',50000.00,3),
(104,'Sarah Johnson','Data Scientist',70000.00,1),
(105,'Emma Wilson','HR Specialist',52000.00,2);
GO

SELECT * FROM Employee4;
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

SELECT * FROM Department;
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


/* 1 . Récupérer  les noms des employés : 
*/
SELECT ep.Employee_Num_E, e.name, 
COUNT(*) AS number_project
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

/* 2. Rédiger une requete permettant de récupérer la liste des projets gérés par chaque département
*/
SELECT p.Title AS TitreProjet, d.Label AS NomDepartement, d.Manager_Name AS NomResponsable
FROM Project p
INNER JOIN Department d
ON p.Department_Num_S = d.Num_S
ORDER BY d.Label, p.Title;
GO

/* 3. Rédiger une requete permettant de récupérer la liste des projets gérés par chaque département
*/

SELECT e.Name, ep.Role
FROM Employee e
INNER JOIN Employee_Project ep
ON e.Num_E = ep.Employee_Num_E
INNER JOIN Project p
ON p.Num_P = ep.Project_Num_P
WHERE p.Title = 'Website Redesign'
ORDER BY e.Name, ep.Role;
GO

/* 4. Rédiger une requete permettant de récupérer le département comptant le plus grand nombre d'employés 
*/
SELECT TOP(1) WITH TIES
	d.Label,d.Manager_Name, COUNT(e.Num_E) AS number_Employee
FROM Department d
LEFT JOIN Employee AS e
ON e.Department_Num_S = d.Num_S
GROUP BY d.Label, d.Num_S, d.Manager_Name
ORDER BY number_Employee DESC;
GO

/* 5. Rédigez une requête pour récupérer les noms et postes
des employés percevant un salaire supérieur à 60 000, y compris les noms de leurs départements.
*/
SELECT e.Name, e.Position, e.salary, d.Label
FROM Employee4 e
INNER JOIN Department d
	ON e.Department_Num_S= d.Num_S
WHERE e.Salary > 60000.00;
GO


/* 6. Rédigez une requête pour récupérer le nombre d’employés assignés à chaque projet, y compris le titre du projet.
*/
SELECT p.Title, COUNT(ep.Employee_Num_E) AS Number_Employees
FROM Project p
LEFT JOIN Employee_Project ep
ON ep.Project_Num_P = p.Num_P
GROUP BY p.Num_P, p.Title
ORDER BY p.Title;
GO

/* 7. Rédigez une requête pour récupérer un résumé des rôles que les employés occupent 
dans différents projets, y compris le nom de l’employé, le titre du projet et le rôle.
*/

SELECT p.Title, e.Name,ep.Role
FROM Project p 
INNER JOIN Employee_Project ep
ON ep.Project_Num_P = p.Num_P
INNER JOIN Employee e
ON e.Num_E = ep.Employee_Num_E
ORDER BY p.Title, e.Name;
GO

/* 8. Rédigez une requête pour récupérer le total des dépenses salariales pour chaque département, 
incluant le label du département et le nom du manager.
*/
SELECT d.Label AS NomDepartement,d.Manager_Name AS NomResponsable, SUM(e.Salary) AS TotalSalaires
FROM Department d
LEFT JOIN Employee e
ON e.Department_Num_S = d.Num_S
GROUP BY e.Department_Num_S, d.Label,d.Manager_Name
ORDER BY d.Label;
GO
--Ajouter la colonne job_id à la table Employees2 :
ALTER TABLE Employees2 ADD job_id INT;
GO

SELECT * FROM Employees2;
GO 

--Modifier des données dans la table Employees2 :  
UPDATE Employees2 
SET job_id = 5
WHERE EmployeeID = 3;
GO

/* Sous-requete à une seule ligne : 
*/
UPDATE Employees2
SET job_id = (
	SELECT job_id
	FROM Employees2 
	WHERE EmployeeID = 3
)
WHERE EmployeeID = 2;
GO

--Sous requete à plusieurs lignes : 
SELECT EmployeeID, LastName, job_id, Salary
FROM Employees2
WHERE Salary < All (
		SELECT Salary
		FROM Employees2
		WHERE job_id = 4
		)
	AND job_id IN (
		SELECT job_id
		FROM Employees2
		WHERE Department='Quality'
	);
GO

--UNION:
SELECT FirstName, job_id, Salary FROM Employees2
WHERE job_id = 3
UNION
SELECT FirstName, job_id, Salary FROM Employees2
WHERE Salary >=1500
ORDER BY FirstName;

--Opérateur d'intersection : 
SELECT FirstName, job_id, Salary FROM Employees2 
WHERE job_id = 5
INTERSECT
SELECT FirstName, job_id, Salary FROM Employees2
WHERE Salary >= 1500
ORDER BY FirstName;

--Opérateur MINUS : 
SELECT FirstName, job_id, Salary FROM Employees2 
WHERE job_id=5
EXCEPT
SELECT FirstName, job_id, Salary FROM Employees2
WHERE Salary >= 350000
ORDER BY FirstName;
GO

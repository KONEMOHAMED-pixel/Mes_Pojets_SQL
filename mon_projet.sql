CREATE DATABASE PractiseDB

--Création d'une table
CREATE TABLE Students2 (
	StudentsID INT PRIMARY KEY,
	Name VARCHAR(50),
	Age INT,
	Email VARCHAR(100)
);

SELECT * FROM Students2; 
GO

CREATE SCHEMA School;
GO

CREATE VIEW ActiveStudents AS 
SELECT Name, Age, Email
FROM Students2
WHERE Age > 18;
GO

CREATE INDEX idx_Name ON Students2(Name);
GO

CREATE TABLE Courses (
	CourseID INT PRIMARY KEY,
	CourseName VARCHAR(50)
);
GO

INSERT INTO Students2(StudentsID, Name, Age, Email)
VALUES
	(1, 'KONE MOHAMED', 'Abidjan'),
	(2, 'TRAORE AMINATA', 'Bouaké');
GO
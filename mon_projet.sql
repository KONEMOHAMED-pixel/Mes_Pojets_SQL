CREATE DATABASE PractiseDB

--Création d'une table
CREATE TABLE Students (
	StudentsID INT PRIMARY KEY,
	Name VARCHAR(50),
	Age INT,
	Email VARCHAR(100)
);

SELECT * FROM Students; 
GO

CREATE SCHEMA School;
GO

CREATE VIEW ActiveStudents AS 
SELECT Name, Age, Email
FROM Students
WHERE Age > 18;
GO

CREATE INDEX idx_Name ON Students(Name);
GO

CREATE TABLE Courses (
	CourseID INT PRIMARY KEY,
	CourseName VARCHAR(50)
);
GO
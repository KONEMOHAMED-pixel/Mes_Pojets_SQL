CREATE DATABASE Industrie_IoT;

USE Industrie_IoT;
GO

--Création de la table
CREATE TABLE Students (
	Students_ID INT PRIMARY KEY,
	Name VARCHAR(50),
	Age INT,
	Email VARCHAR
	);

CREATE SCHEMA School;

--Création de VIEWS
CREATE VIEW ActiveStudents As
SELECT Name, Age, Email
FROM Students
WHERE Age > 18;

CREATE INDEX idx_Name ON Students(Name);

SELECT * FROM Students;

CREATE TABLE Courses (
	CourseID INT PRIMARY KEY,
	CourseName VARCHAR(50)
	);

SELECT * FROM Courses;
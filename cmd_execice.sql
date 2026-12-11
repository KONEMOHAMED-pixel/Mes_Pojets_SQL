CREATE TABLE Seat (
	Seat_no INT UNIQUE,
	Seat_position CHAR(50) 
	);


INSERT INTO Seat VALUES 
(1,'A1'),
(2, 'A2');
GO

SELECT * FROM Seat;


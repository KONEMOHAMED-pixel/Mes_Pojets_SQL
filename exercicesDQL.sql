SELECT * FROM Employee;
GO

SELECT Name,Salary 
FROM Employee
WHERE Salary > 60000.00;
GO

SELECT * FROM Department;
GO

ALTER TABLE Employee ADD department VARCHAR(50);
GO

UPDATE Employee
SET department = 'Production'
WHERE Num_E = 105;
GO

UPDATE Employee
SET department = 'Sales'
WHERE Num_E = 104;
GO

SELECT * FROM Employee;
GO

UPDATE Employee
SET department = 'Sales'
WHERE Num_E = 102;
GO

UPDATE Employee
SET department = 'Maintenance and Automation'
WHERE Num_E = 101;
GO

SELECT Name, department, Salary
FROM Employee
WHERE department ='Sales' OR Salary > 54000;
GO

SELECT Name 
FROM Employee
WHERE Name LIKE 'J%';
GO

SELECT Name, Salary FROM Employee WHERE Salary BETWEEN 40000 AND 60000;
GO

SELECT Name,department FROM Employee WHERE  department IN ('HR', 'IT', 'Sales');
GO

INSERT INTO Employee (Num_E, Name,Salary,department) VALUES
(5, 'KONE MOHAMED',1000000.00,'IT');
GO

SELECT * FROM Employee;
GO

SELECT Name FROM employee WHERE Position IS NULL;
GO

SELECT Name, department,Salary
FROM Employee
WHERE department='Sales' AND Salary > 50000;
GO

INSERT INTO students(name, subject,score)
VALUES
(N'Aicha Koné', N'Math', 92.50),
(N'Issa Traoré', N'English', 95.00),
(N'Aminata Bamba', N'Physics', 76.50);
GO

INSERT INTO products(product_name, category, price, stock, description)
VALUES
(N'Cable USB', N'Accessoires',25.00, 30, N'Cable de 1 mètre'),
(N'Clavier', N'Informatique',50.00, 15, N'Clavier USB');
GO


SELECT name, score
FROM students
WHERE subject = 'Math' AND score > 80;
GO

SELECT product_name, price
FROM products
WHERE price BETWEEN 50 AND 200;
GO

SELECT Name,department
FROM Employee 
WHERE Name LIKE '%John%' AND department = 'Sales';
GO

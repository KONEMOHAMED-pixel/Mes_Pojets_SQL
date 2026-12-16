CREATE TABLE students (
	student_id INT IDENTITY(1, 1) PRIMARY KEY,
	name NVARCHAR(100) NOT NULL,
	subject NVARCHAR(80) NOT NULL,
	score DECIMAL(5, 2) NOT NULL CHECK (score BETWEEN 0 AND 100)
);
GO

CREATE TABLE products (
	product_id INT IDENTITY(1, 1) PRIMARY KEY,
	product_name NVARCHAR(120) NOT NULL,
	category NVARCHAR(80) NOT NULL,
	price DECIMAL(12, 2) NOT NULL CHECK (price >=0),
	stock INT NOT NULL DEFAULT(0) CHECK (stock >=0)
);
GO

ALTER TABLE products ADD description NVARCHAR(255) NULL;
GO
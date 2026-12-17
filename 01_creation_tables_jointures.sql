CREATE TABLE Orders (
	order_id INT IDENTITY(1, 1) PRIMARY KEY,
	customer_id INT NOT NULL,
	order_date DATE NOT NULL,
	CONSTRAINT FK_Orders_Customers FOREIGN KEY (customer_id) REFERENCES Customers(CustomerID)
);
GO

CREATE TABLE Products(
	ProductId INT PRIMARY KEY IDENTITY(1,1),
	ProductName VARCHAR(100) ,
	Price DECIMAL(10,2) NOT NULL ,
	Stock INT NOT NULL,
	IsActive BIT NOT NULL

	
	);

INSERT INTO Products(ProductName,Price,Stock,IsActive) 
VALUES
('Laptop',75000.00,10,1),
('SmartPhone',20000.00,30,1),
('Headphones',1000.00,50,1),
('Mouse',500.00,8,0);

UPDATE Products SET Stock = 50
WHERE ProductName = 'SmartPhone';

DELETE FROM Products WHERE IsActive = 0;

SELECT ProductName,Price,Stock,IsActive FROM Products;

SELECT SUM(Price) AS TotalPrice FROM Products;

SELECT COUNT(Stock) AS TotalAvailableStock FROM Products;
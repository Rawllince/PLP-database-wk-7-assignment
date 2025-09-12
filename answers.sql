-- Use the database
USE salesdb;
-- Transform productdetails_1 into 1NF
SELECT 
    OrderID,
    CustomerName,
    TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(Products, ',', n.n), ',', -1)) AS Product
FROM productdetails_1
JOIN (
    SELECT 1 AS n UNION ALL
    SELECT 2 UNION ALL
    SELECT 3 UNION ALL
    SELECT 4
) n
ON n.n <= 1 + LENGTH(Products) - LENGTH(REPLACE(Products, ',', ''));

-- Step 1: Create the Orders_2NF table
CREATE TABLE IF NOT EXISTS Orders_2NF (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Step 2: Create the OrderDetails_2NF table
CREATE TABLE IF NOT EXISTS OrderDetails_2NF (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders_2NF(OrderID)
);

-- Step 3: Insert into Orders_2NF
INSERT INTO Orders_2NF (OrderID, CustomerName)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Step 4: Insert into OrderDetails_2NF
INSERT INTO OrderDetails_2NF (OrderID, Product, Quantity)
VALUES
(101, 'Laptop', 1),
(101, 'Mouse', 1),
(102, 'Keyboard', 1),
(103, 'Webcam', 1),
(103, 'Monitor', 1);



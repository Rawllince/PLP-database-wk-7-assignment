-- Step 1: Create a new normalized table
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100)
);

-- Step 2: Insert normalized data
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product)
SELECT OrderID,
       CustomerName,
       TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(Products, ',', n.n), ',', -1)) AS Product
FROM ProductDetail
JOIN (
    SELECT 1 AS n UNION ALL
    SELECT 2 UNION ALL
    SELECT 3 UNION ALL
    SELECT 4
) n
ON n.n <= 1 + LENGTH(Products) - LENGTH(REPLACE(Products, ',', ''));

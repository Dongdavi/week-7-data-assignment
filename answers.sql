DROP TABLE IF EXISTS ProductDetail;
OrderID,
CustomerName,
TRIM(SUBSTRING_INDEX(rest, ',', 1)) AS product,
CASE
WHEN INSTR(rest, ',') = 0 THEN ''
ELSE TRIM(SUBSTRING(rest, INSTR(rest, ',') + 1))
END AS rest
FROM split_cte
WHERE rest <> ''
)
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product)
SELECT OrderID, CustomerName, product
FROM split_cte
WHERE product <> '';


-- Verify 1NF result
SELECT * FROM ProductDetail_1NF ORDER BY OrderID, Product;




-- =========================================
-- QUESTION 2 - Achieving 2NF
-- Problem: OrderDetails(OrderID, CustomerName, Product, Quantity) has CustomerName
-- partially dependent on OrderID (i.e., CustomerName depends on OrderID only).
-- Goal: Remove partial dependency so non-key attributes fully depend on the entire PK.
-- Approach: Split into Orders (OrderID PK, CustomerName) and OrderItems (OrderID, Product, Quantity)
-- =========================================


DROP TABLE IF EXISTS OrderDetails;
CREATE TABLE OrderDetails (
OrderID INT,
CustomerName VARCHAR(100),
Product VARCHAR(100),
Quantity INT
) ENGINE=InnoDB;


INSERT INTO OrderDetails (OrderID, CustomerName, Product, Quantity) VALUES
(101, 'John Doe', 'Laptop', 2),
(101, 'John Doe', 'Mouse', 1),
(102, 'Jane Smith', 'Tablet', 3),
(102, 'Jane Smith', 'Keyboard', 1),
(102, 'Jane Smith', 'Mouse', 2),
(103, 'Emily Clark', 'Phone', 1);


-- Create Orders table (removes CustomerName partial dependency)
DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
OrderID INT PRIMARY KEY,
CustomerName VARCHAR(100)
) ENGINE=InnoDB;


-- Populate Orders with distinct OrderID -> CustomerName pairs
INSERT INTO Orders (OrderID, CustomerName)
SELECT DISTINCT OrderID, CustomerName FROM OrderDetails;


-- Create OrderItems table (composite PK: OrderID + Product)
DROP TABLE IF EXISTS OrderItems;
CREATE TABLE OrderItems (
OrderID INT,
Product VARCHAR(100),
Quantity INT,
PRIMARY KEY (OrderID, Product),
CONSTRAINT fk_orderitems_orders FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE
) ENGINE=InnoDB;


-- Populate OrderItems with items (now Quantity depends on full PK (OrderID, Product))
INSERT INTO OrderItems (OrderID, Product, Quantity)
SELECT OrderID, Product, Quantity FROM OrderDetails;


-- Confirm 2NF result:
SELECT * FROM Orders ORDER BY OrderID;
SELECT * FROM OrderItems ORDER BY OrderID, Product;


-- Optional: remove original denormalized table if no longer needed
-- DROP TABLE IF EXISTS OrderDetails;


-- End of script
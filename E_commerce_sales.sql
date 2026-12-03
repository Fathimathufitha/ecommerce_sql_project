-- ===================================================
-- SQL PRACTICE ASSIGNMENT (E-COMMERCE SALES DATABASE)
-- ===================================================

USE ecommerce;

-- Needed for the UPDATE / DELETE statements in Part G
SET SQL_SAFE_UPDATES = 0;

-- ===================================================
-- PART A: BASIC QUERIES
-- ===================================================

-- 1. Display all customers
SELECT * FROM Customers;

-- 2. Display customers from Kerala
SELECT * FROM Customers 
WHERE State = 'Kerala';

-- 3. Display all products from the Electronics category
SELECT * FROM Products 
WHERE Category = 'Electronics';

-- 4. Display products with price greater than 1000
SELECT * FROM Products 
WHERE Price > 1000;

-- 5. Display all completed orders
SELECT * FROM Orders 
WHERE Order_Status = 'Completed';

-- 6. Sort products by price in ascending order
SELECT * FROM Products 
ORDER BY Price ASC;

-- 7. Display the 5 most expensive products
SELECT * FROM Products 
ORDER BY Price DESC
LIMIT 5;

-- ===================================================
-- PART B: AGGREGATE FUNCTIONS
-- ===================================================

-- 8. Find the total number of customers
SELECT COUNT(*) AS Total_Customers FROM Customers;

-- 9. Find the total number of orders
SELECT COUNT(*) AS Total_Orders FROM Orders;

-- 10. Find the average product price
SELECT AVG(Price) AS Average_Price FROM Products;

-- 11. Find the highest product price
SELECT MAX(Price) AS Highest_Price FROM Products;

-- 12. Find the lowest product price
SELECT MIN(Price) AS Lowest_Price FROM Products;

-- 13. Find the total quantity sold for each product
SELECT Product_ID, SUM(Quantity) AS Total_Quantity_Sold 
FROM Order_Details 
GROUP BY Product_ID;


-- ===================================================
-- PART C: GROUP BY & HAVING
-- ===================================================

-- 14. Find the number of customers in each state
SELECT State, COUNT(*) AS Customer_Count 
FROM Customers 
GROUP BY State;

-- 15. Find the number of products in each category
SELECT Category, COUNT(*) AS Product_Count 
FROM Products 
GROUP BY Category;

-- 16. Find the number of orders for each payment mode
SELECT Payment_Mode, COUNT(*) AS Order_Count 
FROM Orders 
GROUP BY Payment_Mode;

-- 17. Display categories having more than 3 products
SELECT Category, COUNT(*) AS Product_Count 
FROM Products 
GROUP BY Category 
HAVING COUNT(*) > 3;


-- ===================================================
-- PART D: JOIN OPERATIONS
-- ===================================================

-- 18. Display customer name and order date
SELECT c.Customer_Name, o.Order_Date 
FROM Customers c 
JOIN Orders o ON c.Customer_ID = o.Customer_ID;

-- 19. Display product name and quantity
SELECT p.Product_Name, od.Quantity 
FROM Products p 
JOIN Order_Details od ON p.Product_ID = od.Product_ID;

-- 20. Display customer name, product name and quantity
SELECT c.Customer_Name, p.Product_Name, od.Quantity 
FROM Customers c 
JOIN Orders o ON c.Customer_ID = o.Customer_ID 
JOIN Order_Details od ON o.Order_ID = od.Order_ID 
JOIN Products p ON od.Product_ID = p.Product_ID;

-- 21. Display Order ID, Customer Name and Order Status
SELECT o.Order_ID, c.Customer_Name, o.Order_Status 
FROM Orders o 
JOIN Customers c ON o.Customer_ID = c.Customer_ID;


-- ===================================================
-- PART E: CASE STATEMENTS
-- ===================================================
-- Definition:
-- A CASE statement evaluates specific conditions and returns a value 
-- when the first condition is met (works like if-then-else logic).

-- 22. Display product name, price and price category: High, Medium or Low
SELECT
Product_Name, 
Price,
CASE
WHEN Price >= 5000 THEN 'High'
WHEN Price >= 1000 AND Price < 5000 THEN 'Medium'
ELSE 'Low'
END AS Price_Category
FROM Products;

-- 23. Display customer name, age and age category: Young, Adult or Senior
SELECT
Customer_Name, 
Age,
CASE
WHEN Age < 25 THEN 'Young'
WHEN Age BETWEEN 25 AND 50 THEN 'Adult'
ELSE 'Senior'
END AS Age_Category
FROM Customers;


-- ===================================================
-- PART F: SIMPLE SUBQUERIES
-- ===================================================
-- Definition:
-- A Subquery is a query written inside another query (usually in the WHERE clause) 
-- where the inner query executes first and passes its result to the outer query.

-- 24. Display products whose price is greater than the average product price
SELECT *
FROM Products 
WHERE Price > (SELECT AVG(Price) FROM Products);

-- 25. Display the product with the highest price
SELECT *
FROM Products 
WHERE Price = (SELECT MAX(Price) FROM Products);


-- ===================================================
-- PART G: UPDATE / ALTER / DELETE
-- ===================================================

-- 26. Increase the price of Electronics products by 10%
UPDATE Products 
SET Price = Price * 1.10
WHERE Category = 'Electronics';

-- 27. Change the status of Order ID 5 to Completed
UPDATE Orders 
SET Order_Status = 'Completed'
WHERE Order_ID = 5;

-- 28. Add an Email column to the Customers table
ALTER TABLE Customers 
ADD Email VARCHAR(100);

-- 29. Modify the Customer_Name column (e.g., increasing size or changing type)
ALTER TABLE Customers 
MODIFY COLUMN Customer_Name VARCHAR(150);

-- 30. Delete cancelled orders
DELETE FROM Orders 
WHERE Order_Status = 'Cancelled';


-- ===================================================
-- PART H: SIMPLE DATA ANALYST QUESTIONS
-- ===================================================

-- 31. Which product has the highest quantity sold?
SELECT p.Product_Name, SUM(od.Quantity) AS Total_Quantity 
FROM Order_Details od 
JOIN Products p ON od.Product_ID = p.Product_ID 
GROUP BY p.Product_ID, p.Product_Name 
ORDER BY Total_Quantity DESC
LIMIT 1;

-- 32. Which category has the most products?
SELECT Category, COUNT(*) AS Product_Count 
FROM Products 
GROUP BY Category 
ORDER BY Product_Count DESC
LIMIT 1;

-- 33. Which payment mode is used most frequently?
SELECT Payment_Mode, COUNT(*) AS Usage_Count 
FROM Orders 
GROUP BY Payment_Mode 
ORDER BY Usage_Count DESC
LIMIT 1;

-- 34. Which state has the highest number of customers?
SELECT State, COUNT(*) AS Customer_Count 
FROM Customers 
GROUP BY State 
ORDER BY Customer_Count DESC
LIMIT 1;

-- 35. Display products whose total quantity sold is less than 10
SELECT p.Product_Name, SUM(od.Quantity) AS Total_Quantity 
FROM Order_Details od 
JOIN Products p ON od.Product_ID = p.Product_ID 
GROUP BY p.Product_ID, p.Product_Name 
HAVING SUM(od.Quantity) < 10;

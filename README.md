# E-commerce Sales SQL Project

A SQL practice project on an e-commerce database. I wrote 35 queries to answer basic and business questions about customers, products, orders and payments.

## Dataset

This is a practice dataset given during my Data Analytics training at Luminar Technolab. It has 4 tables:

| Table | Main columns |
|---|---|
| Customers | Customer_ID, Customer_Name, Age, State |
| Products | Product_ID, Product_Name, Category, Price |
| Orders | Order_ID, Customer_ID, Order_Date, Order_Status, Payment_Mode |
| Order_Details | Order_ID, Product_ID, Quantity |

The CSV files are in the `data` folder.

## Skills Used

- SELECT, WHERE, ORDER BY, LIMIT
- Aggregate functions: COUNT, SUM, AVG, MIN, MAX
- GROUP BY and HAVING
- JOINs (up to 4 tables)
- CASE statements
- Subqueries
- UPDATE, ALTER and DELETE

## Questions Answered

- Which product has the highest quantity sold?
- Which category has the most products?
- Which payment mode is used most?
- Which state has the most customers?
- Which products have total quantity sold less than 10?

## Sample Queries

**Basic queries (SELECT and WHERE)**
![Basic queries](screenshots/q1_start.png)

**Customer name, product name and quantity (3-table JOIN)**
![Query 20](screenshots/q20_join.png)

**Price category using CASE**
![Query 22](screenshots/q22_case.png)

**Products above average price (Subquery)**
![Query 24](screenshots/q24_subquery.png)

**Top selling product**
![Query 31](screenshots/q31_top_product.png)

## Tools

- MySQL
- MySQL Workbench

## How to Run

1. Create a database named `ecommerce`.
2. Import the CSV files from the `data` folder.
3. Open `E_commerce_sales.sql` and run the queries.

## Next Step

I plan to build a Power BI dashboard using this data.

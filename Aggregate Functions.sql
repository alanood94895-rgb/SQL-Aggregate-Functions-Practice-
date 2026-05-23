USE COMPANY;
--Task 1: 

--TOTAL SALARY OF ALL EMPLOYEE
SELECT SUM(SALARY)
FROM EMPLOYEE;

--AVERAGE SALARY
SELECT AVG(SALARY)
FROM EMPLOYEE;

--MAX SALARY
SELECT MAX(SALARY)
FROM EMPLOYEE;

--MIN SALARY
SELECT MIN(SALARY) 
FROM EMPLOYEE;

--COUNT TOTAL NUMBER
SELECT COUNT(*)
FROM EMPLOYEE;


--Task 2: 
--TOTAL SALARY PER DEPARTMENT
SELECT DEB_NUM,
SUM(SALARY) 
FROM EMPLOYEE
GROUP BY DEB_NUM
ORDER BY DEB_NUM;

--TOTAL AVERAGE PER DEPARTMENT
SELECT DEB_NUM,
AVG(SALARY) 
FROM EMPLOYEE
GROUP BY DEB_NUM
ORDER BY DEB_NUM;

--NUMBER OF EMPLOYEE 
SELECT DEB_NUM,
COUNT(*) 
FROM EMPLOYEE
GROUP BY DEB_NUM
ORDER BY DEB_NUM;


--Task 3: 

--Departments where total salary is greater than 10000
SELECT DEB_NUM,
SUM(SALARY)
FROM EMPLOYEE
GROUP BY DEB_NUM
HAVING SUM(SALARY) > 1000;


--Departments with more than 5 employees  
SELECT  DEB_NUM,
COUNT(*) 
FROM EMPLOYEE
GROUP BY DEB_NUM
HAVING COUNT(*) > 3;

--Departments where average salary is above 5000
SELECT  DEB_NUM,
AVG(SALARY) 
FROM EMPLOYEE
GROUP BY DEB_NUM
HAVING AVG(SALARY) > 3;


--CREATING CUSTEMER TABLE 
CREATE TABLE CUSTOMER (
    CUSTOMER_ID INT PRIMARY KEY,
    CUSTOMER_NAME VARCHAR(50),
    CITY VARCHAR(50)
);

INSERT INTO CUSTOMER (CUSTOMER_ID, CUSTOMER_NAME, CITY)
VALUES
(1, 'Ali', 'Muscat'),
(2, 'Sara', 'Sohar'),
(3, 'Omar', 'Salalah'),
(4, 'Noura', 'Muscat'),
(5, 'Khalid', 'Nizwa');


--CREATE TABLE ORDERS
CREATE TABLE ORDERS (
    ORDER_ID INT PRIMARY KEY,
    CUSTOMER_ID INT,
    AMOUNT DECIMAL(10,2),
    ORDER_DATE DATE,
    FOREIGN KEY (CUSTOMER_ID) REFERENCES CUSTOMER(CUSTOMER_ID)
);


INSERT INTO ORDERS (ORDER_ID, CUSTOMER_ID, AMOUNT, ORDER_DATE)
VALUES
(101, 1, 250.00, '2026-01-01'),
(102, 2, 400.00, '2026-01-02'),
(103, 3, 150.00, '2026-01-03'),
(104, 1, 300.00, '2026-01-04'),
(105, 5, 500.00, '2026-01-05');


--Task 4: 

--Total revenue from all orders  
SELECT SUM(AMOUNT) 
FROM ORDERS;


-- Average order amount  
SELECT AVG(AMOUNT) 
FROM ORDERS;

-- Total orders  
SELECT COUNT(*) 
FROM ORDERS;

--Maximum order amount  
SELECT MAX(AMOUNT) 
FROM ORDERS;

--Min order amount  
SELECT MIN(AMOUNT) 
FROM ORDERS;

--Total amount per customer  
SELECT CUSTOMER_ID,
SUM(AMOUNT)
FROM ORDERS
GROUP BY CUSTOMER_ID;

--Task 5: 

--Number of orders per customer  
SELECT CUSTOMER_ID,
COUNT(*)
FROM ORDERS
GROUP BY CUSTOMER_ID;

-- Total amount spent per customer  
SELECT CUSTOMER_ID,
SUM(AMOUNT) 
FROM ORDERS
GROUP BY CUSTOMER_ID;

--Customers who spent more than 100 total 
SELECT CUSTOMER_ID,
SUM(AMOUNT) 
FROM ORDERS
GROUP BY CUSTOMER_ID
HAVING SUM(AMOUNT) > 100;


--Customers with no orders  
SELECT CUSTOMER_ID,
SUM(AMOUNT) 
FROM ORDERS
GROUP BY CUSTOMER_ID
HAVING SUM(AMOUNT) = NULL;


--Task 6: 
--CREATE SALES TABLE  

CREATE TABLE SALES (
    ORDER_ID INT PRIMARY KEY,
    PRODUCT_NAME VARCHAR(50),
    QUANTITY INT,
    PRICE DECIMAL(10,2)
);

INSERT INTO SALES (ORDER_ID, PRODUCT_NAME, QUANTITY, PRICE)
VALUES
(1, 'Laptop', 2, 500.00),
(2, 'Phone', 5, 200.00),
(3, 'Headphones', 10, 50.00),
(4, 'Keyboard', 3, 80.00),
(5, 'Mouse', 7, 30.00);


--Total sales revenue (Quantity × Price) 
SELECT SUM(QUANTITY * PRICE)
FROM SALES;

--Total quantity sold per product
SELECT PRODUCT_NAME,
SUM(QUANTITY)
FROM SALES
GROUP BY PRODUCT_NAME;

--Average price per product
SELECT PRODUCT_NAME,
AVG(PRICE)
FROM SALES
GROUP BY PRODUCT_NAME;

--Task 7: 

-- Total quantity sold per product name  

--Create PRODUCTS table
CREATE TABLE PRODUCTS (
    PRODUCT_ID INT PRIMARY KEY,
    PRODUCT_NAME VARCHAR(50)
);

INSERT INTO PRODUCTS (PRODUCT_ID, PRODUCT_NAME)
VALUES
(1, 'Laptop'),
(2, 'Phone'),
(3, 'Tablet'),
(4, 'Headphones'),
(5, 'Keyboard');


CREATE TABLE ORDERDETAILS (
    ORDER_ID INT,
    PRODUCT_ID INT,
    QUANTITY INT,
    FOREIGN KEY (PRODUCT_ID) REFERENCES PRODUCTS(PRODUCT_ID)
);

INSERT INTO ORDERDETAILS (ORDER_ID, PRODUCT_ID, QUANTITY)
VALUES
(101, 1, 20),
(102, 2, 15),
(103, 1, 10),
(104, 3, 60),
(105, 2, 30);


--Total quantity sold per product name 
SELECT P.PRODUCT_NAME,
SUM(O.QUANTITY) 
FROM ORDERDETAILS O
INNER JOIN PRODUCTS P
ON O.PRODUCT_ID = P.PRODUCT_ID
GROUP BY P.PRODUCT_NAME;

--Products with total quantity greater than 50 
SELECT P.PRODUCT_NAME,
SUM(O.QUANTITY) AS TOTAL_QUANTITY
FROM ORDERDETAILS O
INNER JOIN PRODUCTS P
ON O.PRODUCT_ID = P.PRODUCT_ID
GROUP BY P.PRODUCT_NAME
HAVING SUM(O.QUANTITY) > 50;

--Number of orders per product  

SELECT P.PRODUCT_NAME,
COUNT(O.ORDER_ID) AS TOTAL_ORDERS
FROM ORDERDETAILS O
INNER JOIN PRODUCTS P
ON O.PRODUCT_ID = P.PRODUCT_ID
GROUP BY P.PRODUCT_NAME;


--Create Employees Table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    DepartmentID INT,
    Salary DECIMAL(10,2)
);

INSERT INTO Employees (EmployeeID, Name, DepartmentID, Salary)
VALUES
(1, 'Ali', 1, 1000),
(2, 'Sara', 1, 1500),
(3, 'Omar', 2, 2000),
(4, 'Noura', 2, 2500),
(5, 'Khalid', 3, 3000),
(6, 'Fatma', 3, 3500),
(7, 'Hassan', 1, 1200);

--Maximum salary per department 
SELECT DepartmentID,
MAX(Salary) 
FROM Employees
GROUP BY DepartmentID;

--Minimum salary per department  
SELECT DepartmentID,
MIN(Salary)
FROM Employees
GROUP BY DepartmentID;

--Average salary per department
SELECT DepartmentID,
AVG(Salary) AS AVG_SALARY
FROM Employees
GROUP BY DepartmentID;

--Salary difference (MAX - MIN)
SELECT DepartmentID,
MAX(Salary) - MIN(Salary) 
FROM Employees
GROUP BY DepartmentID;


--TASK10
--total spending per customer
SELECT C.CUSTOMER_NAME,
SUM(O.AMOUNT) 
FROM CUSTOMER C
INNER JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
GROUP BY C.CUSTOMER_NAME;

--Average order value per customer
SELECT C.CUSTOMER_NAME,
AVG(O.AMOUNT) 
FROM CUSTOMER C
INNER JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
GROUP BY C.CUSTOMER_NAME;

--Number of orders per customer
SELECT C.CUSTOMER_NAME,
COUNT(O.ORDER_ID)
FROM CUSTOMER C
INNER JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
GROUP BY C.CUSTOMER_NAME;

--Customers who spent more than 500
SELECT C.CUSTOMER_NAME,
SUM(O.AMOUNT)
FROM CUSTOMER C
INNER JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
GROUP BY C.CUSTOMER_NAME
HAVING SUM(O.AMOUNT) > 500;


--Task 11: 
CREATE TABLE SALES2 (
    SALE_ID INT PRIMARY KEY,
    PRODUCT_ID INT,
    QUANTITY INT,
    PRICE DECIMAL(10,2)
);

INSERT INTO SALES2 (SALE_ID, PRODUCT_ID, QUANTITY, PRICE)
VALUES
(1, 1, 10, 50.00),
(2, 2, 5, 200.00),
(3, 1, 20, 50.00),
(4, 3, 8, 150.00),
(5, 2, 10, 200.00);

--Total revenue per product
SELECT PRODUCT_ID,
SUM(QUANTITY * PRICE)
FROM SALES2
GROUP BY PRODUCT_ID;


--Total quantity sold per product
SELECT PRODUCT_ID,
SUM(QUANTITY)
FROM SALES2
GROUP BY PRODUCT_ID;

--Average price per product
SELECT PRODUCT_ID,
AVG(PRICE) 
FROM SALES2
GROUP BY PRODUCT_ID;

--Products where revenue > 1000
SELECT PRODUCT_ID,
SUM(QUANTITY * PRICE)
FROM SALES2
GROUP BY PRODUCT_ID
HAVING SUM(QUANTITY * PRICE) > 1000;


--Task 12: 
--Total number of orders
SELECT COUNT(*)
FROM Orders;

--Total revenue
SELECT SUM(Amount) 
FROM Orders;

--Average order amount
SELECT AVG(Amount)
FROM Orders;

--Highest and lowest order amount
SELECT 
MAX(Amount),
MIN(Amount)
FROM Orders;

--Task 13: 

--Show total orders per customer name
SELECT C.CUSTOMER_NAME,
COUNT(O.ORDER_ID) 
FROM CUSTOMER C
INNER JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
GROUP BY C.CUSTOMER_NAME;

--Show total spending per customer name
SELECT C.CUSTOMER_NAME,
SUM(O.AMOUNT)
FROM CUSTOMER C
INNER JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
GROUP BY C.CUSTOMER_NAME;

--Show only customers with spending above 1000
SELECT C.CUSTOMER_NAME,
SUM(O.AMOUNT)
FROM CUSTOMER C
INNER JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
GROUP BY C.CUSTOMER_NAME
HAVING SUM(O.AMOUNT) > 1000;


--Show total revenue per product name

SELECT PRODUCT_NAME,
SUM(QUANTITY * PRICE)
FROM SALES
GROUP BY PRODUCT_NAME;


--Show best-selling product (by quantity)

SELECT TOP 1
PRODUCT_NAME,
SUM(QUANTITY)
FROM SALES
GROUP BY PRODUCT_NAME
ORDER BY SUM(QUANTITY) DESC;

--Show most profitable product (by revenue)
SELECT TOP 1
PRODUCT_NAME,
SUM(QUANTITY * PRICE)
FROM SALES
GROUP BY PRODUCT_NAME
ORDER BY SUM(QUANTITY * PRICE) DESC;

--Show products with no sales
SELECT P.PRODUCT_NAME
FROM PRODUCTS P
LEFT JOIN SALES S
ON P.PRODUCT_NAME = S.PRODUCT_NAME
WHERE S.PRODUCT_NAME IS NULL;

--Task 16: 

--Show total salary per department  
SELECT DepartmentID,
SUM(Salary) AS TOTAL_SALARY
FROM Employees
GROUP BY DepartmentID;


--Show average salary per department  
SELECT DepartmentID,
AVG(Salary) AS AVG_SALARY
FROM Employees
GROUP BY DepartmentID;


--Show departments where total salary is above the overall average department salary  

SELECT DepartmentID,
SUM(Salary) AS TOTAL_SALARY
FROM Employees
GROUP BY DepartmentID
HAVING SUM(Salary) >
(
    SELECT AVG(DEPT_TOTAL)
    FROM (
        SELECT SUM(Salary) AS DEPT_TOTAL
        FROM Employees
        GROUP BY DepartmentID
    ) AS DepartmentTotals
);


--Rank departments by total salary (conceptually)

SELECT DepartmentID,
SUM(Salary) AS TOTAL_SALARY,
RANK() OVER (ORDER BY SUM(Salary) DESC) AS DEPT_RANK
FROM Employees
GROUP BY DepartmentID;



--ALTER TABLE TO ADD MISSING COLUMN (SaleDate)
ALTER TABLE SALES
ADD SaleDate DATE;


--1. Show total revenue per day  
SELECT SaleDate,
SUM(Quantity * Price) AS DAILY_REVENUE
FROM SALES
GROUP BY SaleDate
ORDER BY SaleDate;


--2. Show total revenue per month  
SELECT 
YEAR(SaleDate) AS YEAR,
MONTH(SaleDate) AS MONTH,
SUM(Quantity * Price) AS MONTHLY_REVENUE
FROM SALES
GROUP BY YEAR(SaleDate), MONTH(SaleDate)
ORDER BY YEAR(SaleDate), MONTH(SaleDate);


--3. Find the day with highest sales revenue  
SELECT TOP 1
SaleDate,
SUM(Quantity * Price) AS DAILY_REVENUE
FROM SALES
GROUP BY SaleDate
ORDER BY SUM(Quantity * Price) DESC;


--4. Count number of sales per month  
SELECT 
YEAR(SaleDate) AS YEAR,
MONTH(SaleDate) AS MONTH,
COUNT(*) AS TOTAL_SALES
FROM SALES
GROUP BY YEAR(SaleDate), MONTH(SaleDate)
ORDER BY YEAR(SaleDate), MONTH(SaleDate);

--Task 18: Customer Loyalty Analysis 

--Show customers with more than 5 orders  
SELECT CUSTOMER_ID,
COUNT(ORDER_ID) AS TOTAL_ORDERS
FROM ORDERS
GROUP BY CUSTOMER_ID
HAVING COUNT(ORDER_ID) > 5;


--Show customers whose average order value is above 200  
SELECT CUSTOMER_ID,
AVG(AMOUNT) AS AVG_ORDER_VALUE
FROM ORDERS
GROUP BY CUSTOMER_ID
HAVING AVG(AMOUNT) > 200;


--Show top 3 customers by total spending  
SELECT TOP 3
CUSTOMER_ID,
SUM(AMOUNT) AS TOTAL_SPENDING
FROM ORDERS
GROUP BY CUSTOMER_ID
ORDER BY SUM(AMOUNT) DESC;


--Find customers who placed only one order  
SELECT CUSTOMER_ID,
COUNT(ORDER_ID) AS TOTAL_ORDERS
FROM ORDERS
GROUP BY CUSTOMER_ID
HAVING COUNT(ORDER_ID) = 1;


--Task 19: Product Category Performance 

--CREATE CATEGORIES TABLE
CREATE TABLE CATEGORIES (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50)
);

--INSERT DATA INTO CATEGORIES
INSERT INTO CATEGORIES (CategoryID, CategoryName)
VALUES
(1, 'Electronics'),
(2, 'Mobile'),
(3, 'Accessories');


--Task 20: Null Handling in Aggregation 
--1. Count employees with non-null salary  
SELECT COUNT(Salary) AS NON_NULL_SALARY_EMPLOYEES
FROM Employees
WHERE Salary IS NOT NULL;


--2. Show departments including those with NULL salaries  
SELECT DepartmentID,
COUNT(EmployeeID) AS TOTAL_EMPLOYEES,
SUM(Salary) AS TOTAL_SALARY
FROM Employees
GROUP BY DepartmentID;


--3. Calculate average salary ignoring NULL values  
SELECT DepartmentID,
AVG(Salary) AS AVG_SALARY
FROM Employees
GROUP BY DepartmentID;


--4. Show departments where all salaries are NULL  
SELECT DepartmentID
FROM Employees
GROUP BY DepartmentID
HAVING COUNT(Salary) = 0;





CREATE TABLE sales ( 
 invoice_id VARCHAR(30) NOT NULL PRIMARY KEY,
 branch VARCHAR(3) NOT NULL,
 city VARCHAR(30) NOT NULL,
 customer_type VARCHAR(30) NOT NULL,
 gender VARCHAR(10) NOT NULL ,
 product_line VARCHAR(100) NOT NULL,
 unit_price DECIMAL(10,2) NOT NULL,
 quantity INT NOT NULL ,
 VAT FLOAT(6,4) NOT NULL ,
 total DECIMAL(10,2) NOT NULL ,
 date DATE NOT NULL ,
 time TIMESTAMP NOT NULL ,
 payment_method DECIMAL(10,2) NOT NULL ,
 cogs DECIMAL(10,2) NOT NULL ,
 gross_margin_percentage FLOAT(11,9) NOT NULL,
 gross_income DECIMAL(10,2) ,
 rating FLOAT(2,1));
 

 
 INSERT INTO sales (invoice_id, branch, city, customer_type, gender, product_line, unit_price, quantity, VAT, total, date, time, payment_method, cogs, gross_margin_percentage, gross_income, rating) VALUES
('INV001', 'A', 'New York', 'Member', 'Female', 'Health and beauty', 23.45, 5, 0.0750, 125.95, '2023-07-01', '2023-07-01 10:15:00', 1, 117.13, 0.123456789, 8.82, 9.1),
('INV002', 'B', 'Los Angeles', 'Normal', 'Male', 'Electronic accessories', 15.00, 3, 0.0700, 48.30, '2023-07-02', '2023-07-02 12:30:00', 2, 45.10, 0.067800123, 3.20, 8.7),
('INV003', 'C', 'Chicago', 'Member', 'Female', 'Home and lifestyle', 35.70, 2, 0.0900, 78.54, '2023-07-03', '2023-07-03 15:45:00', 1, 73.60, 0.065432189, 4.94, 9.4),
('INV004', 'A', 'Houston', 'Normal', 'Male', 'Health and beauty', 12.50, 4, 0.0650, 53.25, '2023-07-04', '2023-07-04 11:00:00', 3, 50.00, 0.060001123, 3.25, 8.0),
('INV005', 'B', 'Phoenix', 'Member', 'Female', 'Electronic accessories', 45.00, 1, 0.0800, 48.60, '2023-07-05', '2023-07-05 16:15:00', 2, 44.80, 0.085456723, 3.80, 9.0),
('INV006', 'C', 'Philadelphia', 'Normal', 'Male', 'Home and lifestyle', 22.50, 6, 0.0700, 144.90, '2023-07-06', '2023-07-06 09:30:00', 1, 136.50, 0.095120000, 8.40, 8.5),
('INV007', 'A', 'San Antonio', 'Member', 'Female', 'Health and beauty', 30.00, 2, 0.0500, 63.00, '2023-07-07', '2023-07-07 13:45:00', 3, 60.00, 0.090050333, 3.00, 9.2),
('INV008', 'B', 'San Diego', 'Normal', 'Male', 'Electronic accessories', 20.00, 5, 0.0850, 108.50, '2023-07-08', '2023-07-08 17:00:00', 2, 100.00, 0.093333345, 8.50, 8.8),
('INV009', 'C', 'Dallas', 'Member', 'Female', 'Home and lifestyle', 18.75, 3, 0.0750, 60.94, '2023-07-09', '2023-07-09 12:15:00', 1, 56.25, 0.081234567, 4.69, 9.3),
('INV010', 'A', 'San Jose', 'Normal', 'Male', 'Health and beauty', 25.00, 1, 0.0700, 26.75, '2023-07-10', '2023-07-10 15:30:00', 3, 25.00, 0.064000125, 1.75, 8.1),
('INV011', 'B', 'Austin', 'Member', 'Female', 'Electronic accessories', 40.00, 4, 0.0650, 170.20, '2023-07-11', '2023-07-11 18:45:00', 2, 160.00, 0.088000125, 10.20, 9.5),
('INV012', 'C', 'Jacksonville', 'Normal', 'Male', 'Home and lifestyle', 29.90, 2, 0.0550, 62.94, '2023-07-12', '2023-07-12 09:00:00', 1, 59.80, 0.094500123, 3.14, 8.6);

ALTER TABLE SALES
ADD DAYNAME VARCHAR(30);
 
SELECT * FROM SALES;

SELECT DATE,DAYNAME(DATE)
FROM SALES;

SELECT DATE,MONTHNAME(DATE)
FROM SALES;

ALTER TABLE SALES
ADD TIMEOFDAY VARCHAR(40);

UPDATE SALES
SET TIMEOFDAY=(
CASE
WHEN 'TIME'BETWEEN'00:00:00'AND'12:00:00'THEN'MORNING'
WHEN 'TIME'BETWEEN'12:00:00'AND'9:00:00'THEN'AFTERNOON'
ELSE'NIGHT'
END);

SELECT CITY,COUNT(*) AS TOTALCITY 
FROM SALES
GROUP BY CITY;

SELECT DISTINCT(CITY),BRANCH 
FROM SALES;

SELECT DISTINCT(PRODUCT_LINE)
FROM SALES;

select product_line,max(quantity)
as new_count from sales
group by product_line
order by new_count desc
limit 1; 

SELECT PRODUCT_LINE,MAX(PAYMENT_METHOD)
AS METHOD FROM SALES
GROUP BY PRODUCT_LINE
ORDER BY METHOD DESC
LIMIT 1;

SELECT CITY,SUM(GROSS_INCOME) AS INCOME 
FROM SALES 
GROUP BY CITY;

SELECT PRODUCT_LINE,MAX(TOTAL)
AS LARGEST_TOTAL FROM SALES
GROUP BY PRODUCT_LINE
ORDER BY LARGEST_TOTAL DESC
LIMIT 1;

SELECT GENDER,MAX(PRODUCT_LINE) AS CUSTOMER
FROM SALES
GROUP BY GENDER
ORDER BY CUSTOMER ASC;




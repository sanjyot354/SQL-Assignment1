--SQL- ASSIGNMENT-1 (ITEMS AND PRODCUTS DATABASE)

--Basics Questions:-
--1. Create two Databases Name :- Brands , and  Products:
CREATE DATABASE Brands;
CREATE DATABASE Products;

/*2. Create two tables in SQL Server  name  as ITEMS_TABLE 
in Brands database and PRODUCT_TABLE  in Products 
database.*/
CREATE TABLE ITEMS_TABLE (
Item_Id INT,
Item_description VARCHAR (200),
Vendor_Nos INT,
Vendor_Name VARCHAR(200),
Bottle_Size INT,
Bottle_Price DECIMAL(4,2)
);

USE Products
CREATE TABLE PRODUCTS_TABLE(                              
    Product_Id INT,
    Country VARCHAR(50),
    Products VARCHAR(50),
    Units_Solds INT,
    Manufacturing_Price INT,
    Sale_Price INT,
    Gross_Sales INT,
    Sales INT,
    COGS INT,
    Profit INT,
    Dates DATE,
    Month_Number INT,
    Month_Name VARCHAR(20),
    Year_Number INT
);

/*3. After Creating both the tables Add records in that tables (records are available in ITEMS_TABLE Sheet and 
PRODUCTS_TABLE Sheet)*/
INSERT INTO ITEMS_TABLE(Item_Id,Item_description ,Vendor_Nos ,Vendor_Name , Bottle_Size , Bottle_Price )
VALUES
(1,'Travis Hasse Apple Pie ', 305 , 'Mhw Ltd' , 750, 9.77),
(2,'Darsiti Xtabmentun',391,'Anchor distilling (preiss import)',750,14.12),
(3,'Hiram Walker Peach Brandy',370,'Pernod Ricard Usa/austin Nichols',1000,6.5),
(4,'Oak Cross Whisky ', 305 , 'Mhw Ltd',750,25.33),
(5,'Uv Red (cherry)  Vodka ',380,'Phillips Beverage Company',200,1.97),
(6,'Heaven Hill Old ', 259 ,'Heaven Hill Distilleries Inc.',750,6.37),
(7,'Hyde Herbal Liqueur ',194 , 'Fire tail Brands LIc',750,5.06),
(8,'Dupont Calvados Fine Reserve ',403 ,'Robert Kacher Selections',750,23.61);

--PRODUCTS_TABLE Records
USE Products
INSERT INTO PRODUCTS_TABLE(Product_Id,Country,Products,Units_Solds,Manufacturing_Price,Sale_Price,Gross_Sales,Sales,COGS,
Profit,Dates,Month_Number,Month_Name,Year_Number)
VALUES
(1,'Canada','Carretra',1618.5,3,20,32370,32370,16185,16185,'2014-01-1',1,'January',2014),
(2,'Jermany','Carretra',1321,3,20,26420,26420,13210,13210,'2014-01-6',1,'January',2015),
(3,'France','Carretra',2178,3,15,32670,32670,21780,10890,'2014-06-1',6,'June',2016),
(4,'Germany','Carretra',888,3,15,13320,13320,8880,4440,'2014-06-1',6,'June',2017),
(5,'Mexico','Carretra',2470,3,15,37050,37050,24700,12350,'2024-06-1',6,'June',2018),
(6,'Germany','Carretra',1513,3,350,529550,529550,393380,136170,'2024-12-1',12,'December',2019),
(7,'Germany','Montana',921,5,15,13815,13815,9210,4605,'2014-03-1',3,'March',2020),
(8,'Canada','Montara',2518,5,12,30216,30216,7554,22662,'2014-06-1',6,'June',2021);

--4. Delete those product having the Units Sold 1618.5 , 888 and 2470.
DELETE FROM PRODUCTS_TABLE
WHERE Units_Solds IN (1618.5,888,2470);

--5. Select all records from the ITEMS_TABLE table.
USE Brands
SELECT * FROM ITEMS_TABLE;

--6. Select the item_description and bottle_price for all items in the ITEMS_TABLE table.
SELECT item_description,Bottle_Price
FROM ITEMS_TABLE;

--7. Find the item_description and bottle_price of items where bottle_price is greater than 20. 
SELECT Item_description ,bottle_price
FROM ITEMS_TABLE
WHERE Bottle_Price > 20;

--8. Select Unique Country from the product_sales tab.
USE Products
SELECT DISTINCT Country
FROM PRODUCTS_TABLE;

--9. Count the number of Countries in the product_sales table.
SELECT COUNT (Country) AS Totalcountries
FROM PRODUCTS_TABLE;

--10. How Many Countries are there which contain the sales price between 10 to 20 
SELECT COUNT( Country) AS BetweenSales
FROM PRODUCTS_TABLE
WHERE Sale_Price BETWEEN 10 AND 20;

--Intermediate Questions :-
------------------------------------------------------------------------------
--PRODUCTS_SALES_TABLE:-
USE Products
SELECT * FROM PRODUCTS_TABLE 

--1. Find the Total Sale Price  and  Gross Sales .
SELECT
     SUM (Sale_Price) AS TotalsalesPrice,
	 SUM (Gross_Sales) AS TotalGrossSales
FROM PRODUCTS_TABLE;

--2. In which year we have got the highest sales .
SELECT TOP 1 Year_Number, SUM(Sales) AS TotalSales
FROM PRODUCTS_TABLE
GROUP BY Year_Number
ORDER BY TotalSales DESC;

--3. Which Product having the sales of $ 37,050.00.
SELECT *
FROM PRODUCTS_TABLE
WHERE Sales = 37050;

--4. Which Countries lies between profit of $ 4,605 to $  22 , 662.00 
SELECT Country, Profit
FROM PRODUCTS_TABLE
WHERE Profit BETWEEN 4605 AND 22662;

--5. Which Product Id having the sales of $ 24 , 700.00 
SELECT Product_Id, Sales
FROM PRODUCTS_TABLE
WHERE Sales = 24700

--6. Find the total Units Sold for each Country.
SELECT Country , SUM (Units_Solds) AS TotalUnitsSolds
FROM PRODUCTS_TABLE
GROUP BY Country;

--7. Find the average sales for each country.
SELECT Country, AVG ( Sales) AS AVGsales
FROM PRODUCTS_TABLE
GROUP BY Country;

--8. Retrieve all products sold in 2014
SELECT * FROM PRODUCTS_TABLE
WHERE Year_Number = 2014;

--9. Find the maximum Profit in the product_sales table. 
SELECT MAX(Profit) AS MAXprofit
FROM PRODUCTS_TABLE
;

--10. Retrieve the records from product_sales where Profit is greater than the average Profit of all records.
SELECT * FROM PRODUCTS_TABLE
WHERE Profit> (SELECT AVG( Profit) FROM PRODUCTS_TABLE);

--Question on ITEMS _TABLE
USE Brands
SELECT * FROM ITEMS_TABLE
--11. Find the item_description having the bottle size of 750
SELECT Item_description,Bottle_Size
FROM ITEMS_TABLE
WHERE Bottle_Size=750;

--12.Find the vendor Name having the vendor_nos 305 , 380 ,391.
SELECT Vendor_Name , Vendor_Nos
FROM ITEMS_TABLE
WHERE Vendor_Nos IN ( 305 , 380,391);

--13.What is total Bottle_price  .
SELECT SUM (Bottle_Price) AS TotalBottlePrice
FROM ITEMS_TABLE;

--14.Make Primary Key to Item_id.

SELECT * FROM  ITEMS_TABLE
WHERE Item_Id IS NULL;

ALTER TABLE ITEMS_TABLE
ALTER COLUMN Item_Id INT NOT NULL;

ALTER TABLE ITEMS_TABLE
ADD CONSTRAINT PK_Item PRIMARY KEY (Item_Id);

--Which item id having the bottle_price of $ 5.06.
SELECT Item_Id , Bottle_Price
FROM ITEMS_TABLE
WHERE Bottle_Price=5.06;

--Advance Questions:- 
------------------------------------------------------------------------------------------------------------------------------------------ 
SELECT * FROM ITEMS_TABLE;
SELECT * FROM PRODUCTS_TABLE;

--1. Apply INNER  , FULL OUTER , LEFT JOIN types on both the table .
--INNER JOIN
SELECT I.Item_Id , I.Vendor_Name , P.Product_Id ,P.Products
FROM ITEMS_TABLE I
INNER JOIN PRODUCTS_TABLE P
ON
I.Item_Id = P.Product_Id;

--FULL OUTER JOIN:-
SELECT I.Item_Id , I.Vendor_Name , P.Product_Id ,P.Products
FROM ITEMS_TABLE I
FULL OUTER JOIN PRODUCTS_TABLE P
ON I.Item_Id = P.Product_Id;

--LEFT JOIN:-
SELECT I.Item_Id ,I.Vendor_Name , P.Product_Id , p.Products
FROM ITEMS_TABLE I
LEFT JOIN PRODUCTS_TABLE P
ON I.Item_Id = P. Product_Id;

 --2.Find the item_description and Product having the gross sales of 13,320.00.
 SELECT   I.Item_description , P.Products ,P.Gross_Sales
 FROM ITEMS_TABLE I
 
 JOIN PRODUCTS_TABLE P
 ON
 I.Item_Id =P.Product_Id
 WHERE Gross_Sales =13320;

--3.Split the Item_description Column into Columns Item_desc1 and Item_desc2.
SELECT 
    Item_Id,
    Item_description,
    LEFT(Item_description, CHARINDEX(' ', Item_description) - 1) AS Item_desc1,
    SUBSTRING(Item_description, CHARINDEX(' ', Item_description) + 1, LEN(Item_description)) AS Item_desc2
FROM ITEMS_TABLE

--4. Find the top 3 most expensive items in the ITEMS_TABLE table.
SELECT TOP 3 Item_description, Bottle_Price
FROM ITEMS_TABLE
ORDER BY Bottle_Price DESC;

--5. Find the total Gross Sales and Profit for each Product in each Country. 
SELECT Country ,Products ,
       SUM (Gross_Sales) AS Total_GrossSales,
       SUM (Profit) AS Total_Profit
FROM PRODUCTS_TABLE
GROUP BY Country , Products;

--6. Find the vendor_name and item_description of items with a bottle_size of 750 and bottle_price less than 10.
SELECT Vendor_Name ,Item_description ,Bottle_Size,Bottle_Price
FROM ITEMS_TABLE
WHERE Bottle_Size = 750 AND
      Bottle_Price < 10;

-- 7. Find the Product with the highest Profit in 2019. 
SELECT * FROM PRODUCTS_TABLE
SELECT TOP 1 Profit , Products ,Year_Number
FROM PRODUCTS_TABLE
WHERE Year_Number = 2019
ORDER BY Profit DESC;

/*8. Retrieve the Product_Id and Country of all records where the 
Profit is at least twice the COGS. */

SELECT Product_Id , Country , COGS 
FROM PRODUCTS_TABLE
WHERE Profit <= 2* COGS;

--9. Find the Country that had the highest total Gross Sales in 2018
SELECT TOP 1  Country ,SUM(Gross_Sales) AS TotalGrossSales
FROM PRODUCTS_TABLE
WHERE Year_Number = 2018
GROUP BY Country
ORDER BY TotalGrossSales DESC ;

--10. Calculate the total Sales for each Month Name across all years.
SELECT Month_Name , SUM (Sales) AS TotalSales
FROM PRODUCTS_TABLE
GROUP BY Month_Name , Month_Number
ORDER BY TotalSales;

/*
11. List the item_description and vendor_name for items whose vendor_nos 
exists more than once in the ITEMS_TABLE table.*/
SELECT * FROM ITEMS_TABLE;
SELECT Item_description , Vendor_Name ,Vendor_Nos
FROM ITEMS_TABLE
WHERE Vendor_Nos IN ( SELECT Vendor_Nos
                      FROM ITEMS_TABLE
					  GROUP BY Vendor_Nos 
					  HAVING COUNT (*)>1
					  );


/*12.Find the average Manufacturing Price for Product in each 
Country and only include those Country and Product 
combinations where the average is above 3.*/
SELECT Country ,Products, AVG (Manufacturing_Price) AS AVG_ManufacturingPrice 
FROM PRODUCTS_TABLE
GROUP BY Country,Products
HAVING AVG(Manufacturing_Price) >3;

--Super-Advance Questions:-
------------------------------------------------------------------------------------------------------------------------------------------ 
/*1. Find the item_description and bottle_price of items that have 
the same vendor_name as items with Item_Id 1.*/
SELECT Item_description , Bottle_Price
FROM ITEMS_TABLE
WHERE Vendor_Name=( SELECT Vendor_Name
                    FROM ITEMS_TABLE
					WHERE Item_Id=1);
					
/*2. Create a stored procedure to retrieve all records from the 
ITEMS_TABLE table where bottle_price is greater than a given 
value.*/ 

CREATE PROCEDURE ItemsAbovePrice
@MinPrice INT
AS 
BEGIN 
SELECT Item_Id ,Item_description , Bottle_Price
FROM ITEMS_TABLE
WHERE Bottle_Price > @MinPrice
END;

EXEC ItemsAbovePrice @MinPrice = 10;

--3. Create a stored procedure to insert a new record into the PRODUCTS_TABLE table.
CREATE PROCEDURE InsertNewRecordsProducts
@Product_Id INT,@Country VARCHAR(50),@Products VARCHAR (50),@Units_Solds INT,
@Manufacturing_Price INT,@Sale_Price INT,@Gross_Sales INT,@Sales INT,@COGS INT,@Profit INT,
@Dates DATE,@Month_Number INT,@Month_Name VARCHAR (20),@Year_Number INT
AS 
BEGIN 
INSERT INTO PRODUCTS_TABLE (Product_Id,Country,Products,Units_Solds,Manufacturing_Price,
                            Sale_Price,Gross_Sales,Sales,COGS,Profit,Dates,Month_Number,
							Month_Name,Year_Number)
	VALUES (@Product_Id,@Country,@Products,@Units_Solds,@Manufacturing_Price,@Sale_Price,@Gross_Sales,
	        @Sales, @COGS,@Profit,@Dates,@Month_Number,@Month_Name,@Year_Number)
END;

EXEC InsertNewRecordsProducts @Product_Id = 9,
@Country='Italy',
@Products ='Carretra',
@Units_Solds = 950,
@Manufacturing_Price=5,
@Sale_Price =650,
@Gross_Sales=35502,
@Sales =35502,
@COGS = 12751,
@Profit=12751,
@Dates ='2014-06-25',
@Month_Number =6,
@Month_Name = 'June',
@Year_Number = 2022;

SELECT * FROM PRODUCTS_TABLE;

/*4. Create a trigger to automatically update the Gross_Sales field in 
the PRODUCTS_TABLE table whenever Units_Sold or Sale_Price is 
updated.*/
CREATE TRIGGER trg_UpdateGrossSales
ON PRODUCTS_TABLE
AFTER UPDATE 
AS BEGIN UPDATE PRODUCTS_TABLE 
         SET Gross_Sales =i.Units_Solds* i.Sale_Price
		 FROM PRODUCTS_TABLE  P
		 INNER JOIN inserted  I
		 ON P.Product_Id = i.Product_Id
		 END;
--UPdated GrosssSales
UPDATE PRODUCTS_TABLE
SET Units_Solds=25 , Sale_Price=40
WHERE Product_Id=1;

SELECT Product_Id, Units_Solds , Sale_Price ,Gross_Sales
FROM PRODUCTS_TABLE
WHERE Product_Id=1;

/*5. Write a query to find all item_description in the ITEMS_TABLE 
table that contain the word "Whisky" regardless of case.*/

SELECT Item_description
FROM ITEMS_TABLE
WHERE (Item_description) LIKE '%Whisky%';
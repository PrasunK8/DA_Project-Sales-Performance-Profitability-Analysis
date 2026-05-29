SET GLOBAL local_infile = 1;

CREATE DATABASE sales_profitability_analysis;
USE sales_profitability_analysis;

CREATE TABLE global_superstore (

    `Row ID` VARCHAR(20),
    `Order ID` VARCHAR(30),
    `Order Date` VARCHAR(30),
    `Ship Date` VARCHAR(30),
    `Ship Mode` VARCHAR(50),
    `Customer ID` VARCHAR(30),
    `Customer Name` VARCHAR(100),
    Segment VARCHAR(50),
    City VARCHAR(100),
    State VARCHAR(100),
    Country VARCHAR(100),
    `Postal Code` VARCHAR(20),
    Market VARCHAR(50),
    Region VARCHAR(50),
    `Product ID` VARCHAR(50),
    Category VARCHAR(50),
    `Sub-Category` VARCHAR(50),
    `Product Name` TEXT,
    Sales VARCHAR(30),
    Quantity VARCHAR(10),
    Discount VARCHAR(10),
    Profit VARCHAR(30),
    `Shipping Cost` VARCHAR(30),
    `Order Priority` VARCHAR(30)
);

LOAD DATA LOCAL INFILE 'C:/Data Analytics/Projects/Project2 Sales Performance & Profitability Analysis/Global_Superstore2.csv'
INTO TABLE global_superstore
CHARACTER SET latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*)
FROM global_superstore;

CREATE TABLE global_superstore_clean AS
SELECT
    `Row ID` AS Row_ID,
    `Order ID` AS Order_ID,
    STR_TO_DATE(`Order Date`, '%d-%m-%Y') AS Order_Date,
    STR_TO_DATE(`Ship Date`, '%d-%m-%Y') AS Ship_Date,
    `Ship Mode` AS Ship_Mode,
    `Customer ID` AS Customer_ID,
    `Customer Name` AS Customer_Name,
    Segment,
    City,
    State,
    Country,
    `Postal Code` AS Postal_Code,
    Market,
    Region,
    `Product ID` AS Product_ID,
    Category,
    `Sub-Category` AS Sub_Category,
    `Product Name` AS Product_Name,
    CAST(TRIM(Sales) AS DOUBLE) AS Sales,
    CAST(TRIM(Quantity) AS UNSIGNED) AS Quantity,
    CAST(TRIM(Discount) AS DOUBLE) AS Discount,
    CAST(TRIM(Profit) AS DOUBLE) AS Profit,
    CAST(TRIM(`Shipping Cost`) AS DOUBLE) AS Shipping_Cost,
    `Order Priority` AS Order_Priority
FROM global_superstore;

SELECT COUNT(*)
FROM global_superstore_clean;

DESCRIBE global_superstore_clean;

SELECT
MIN(Order_Date) AS Earliest_Order_Date,
MAX(Order_Date) AS Latest_Order_Date
FROM global_superstore_clean;

SELECT
COUNT(*) AS Null_Order_Dates
FROM global_superstore_clean
WHERE Order_Date IS NULL;

SELECT
MIN(Sales) AS Min_Sales,
MAX(Sales) AS Max_Sales
FROM global_superstore_clean;

SELECT
MIN(Profit) AS Min_Profit,
MAX(Profit) AS Max_Profit
FROM global_superstore_clean;

SELECT
ROUND(SUM(Sales),2) AS Total_Sales
FROM global_superstore_clean;

SELECT
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean;

SELECT
COUNT(*) AS Total_Rows,
COUNT(DISTINCT Order_ID) AS Unique_Orders
FROM global_superstore_clean;

SELECT
COUNT(*) AS Missing_Postal_Codes
FROM global_superstore_clean
WHERE Postal_Code IS NULL
OR Postal_Code = '';

SELECT
ROUND(SUM(Sales),2) AS Total_Sales
FROM global_superstore_clean;

SELECT
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean;

SELECT
COUNT(DISTINCT Order_ID) AS Total_Orders
FROM global_superstore_clean;

SELECT
COUNT(DISTINCT Customer_ID) AS Total_Customers
FROM global_superstore_clean;

SELECT
ROUND(
SUM(Sales) /
COUNT(DISTINCT Order_ID),
2
) AS Average_Order_Value
FROM global_superstore_clean;

SELECT
ROUND(
(SUM(Profit)/SUM(Sales))*100,
2
) AS Profit_Margin_Percentage
FROM global_superstore_clean;

SELECT
SUM(Quantity) AS Total_Quantity_Sold
FROM global_superstore_clean;

SELECT
ROUND(AVG(Shipping_Cost),2) AS Average_Shipping_Cost
FROM global_superstore_clean;

SELECT
Category,
ROUND(SUM(Sales),2) AS Total_Sales
FROM global_superstore_clean
GROUP BY Category
ORDER BY Total_Sales DESC;

SELECT
Category,
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean
GROUP BY Category
ORDER BY Total_Profit DESC;

SELECT
Category,
ROUND(SUM(Sales),2) AS Total_Sales,
ROUND(SUM(Profit),2) AS Total_Profit,
ROUND(
(SUM(Profit)/SUM(Sales))*100,
2
) AS Profit_Percentage
FROM global_superstore_clean
GROUP BY Category
ORDER BY Profit_Percentage DESC;

SELECT
Sub_Category,
ROUND(SUM(Sales),2) AS Total_Sales
FROM global_superstore_clean
GROUP BY Sub_Category
ORDER BY Total_Sales DESC;

SELECT
Sub_Category,
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean
GROUP BY Sub_Category
ORDER BY Total_Profit DESC;

SELECT
Sub_Category,
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean
GROUP BY Sub_Category
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;

SELECT
Region,
ROUND(SUM(Sales),2) AS Total_Sales
FROM global_superstore_clean
GROUP BY Region
ORDER BY Total_Sales DESC;

SELECT
Region,
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean
GROUP BY Region
ORDER BY Total_Profit DESC;

SELECT
Region,
ROUND(
(SUM(Profit)/SUM(Sales))*100,
2
) AS Profit_Margin_Percentage
FROM global_superstore_clean
GROUP BY Region
ORDER BY Profit_Margin_Percentage DESC;

SELECT
Market,
ROUND(SUM(Sales),2) AS Total_Sales
FROM global_superstore_clean
GROUP BY Market
ORDER BY Total_Sales DESC;

SELECT
Market,
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean
GROUP BY Market
ORDER BY Total_Profit DESC;

SELECT
Country,
ROUND(SUM(Sales),2) AS Total_Sales
FROM global_superstore_clean
GROUP BY Country
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT
Country,
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean
GROUP BY Country
ORDER BY Total_Profit ASC
LIMIT 10;

SELECT
Segment,
ROUND(SUM(Sales),2) AS Total_Sales
FROM global_superstore_clean
GROUP BY Segment
ORDER BY Total_Sales DESC;

SELECT
Segment,
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean
GROUP BY Segment
ORDER BY Total_Profit DESC;

SELECT
Segment,
ROUND(
(SUM(Profit)/SUM(Sales))*100,
2
) AS Profit_Margin_Percentage
FROM global_superstore_clean
GROUP BY Segment
ORDER BY Profit_Margin_Percentage DESC;

SELECT
Customer_Name,
ROUND(SUM(Sales),2) AS Total_Sales
FROM global_superstore_clean
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT
Customer_Name,
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean
GROUP BY Customer_Name
ORDER BY Total_Profit DESC
LIMIT 10;

SELECT
Customer_Name,
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean
GROUP BY Customer_Name
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;

SELECT
Ship_Mode,
COUNT(*) AS Total_Orders
FROM global_superstore_clean
GROUP BY Ship_Mode
ORDER BY Total_Orders DESC;

SELECT
Ship_Mode,
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean
GROUP BY Ship_Mode
ORDER BY Total_Profit DESC;

SELECT
Ship_Mode,
ROUND(AVG(Shipping_Cost),2) AS Average_Shipping_Cost
FROM global_superstore_clean
GROUP BY Ship_Mode
ORDER BY Average_Shipping_Cost DESC;

SELECT
ROUND(
AVG(DATEDIFF(Ship_Date, Order_Date)),
2
) AS Average_Delivery_Days
FROM global_superstore_clean;

SELECT
Product_Name,
ROUND(SUM(Sales),2) AS Total_Sales
FROM global_superstore_clean
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT
Product_Name,
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean
GROUP BY Product_Name
ORDER BY Total_Profit DESC
LIMIT 10;

SELECT
Product_Name,
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean
GROUP BY Product_Name
ORDER BY Total_Profit ASC
LIMIT 10;

SELECT
Product_Name,
ROUND(SUM(Sales),2) AS Total_Sales,
RANK() OVER(
ORDER BY SUM(Sales) DESC
) AS Sales_Rank
FROM global_superstore_clean
GROUP BY Product_Name;

SELECT
Product_Name,
ROUND(SUM(Profit),2) AS Total_Profit,
DENSE_RANK() OVER(
ORDER BY SUM(Profit) DESC
) AS Profit_Rank
FROM global_superstore_clean
GROUP BY Product_Name;

SELECT
YEAR(Order_Date) AS Order_Year,
MONTH(Order_Date) AS Order_Month,
ROUND(SUM(Sales),2) AS Monthly_Sales
FROM global_superstore_clean
GROUP BY
YEAR(Order_Date),
MONTH(Order_Date)
ORDER BY
Order_Year,
Order_Month;

SELECT
YEAR(Order_Date) AS Order_Year,
MONTH(Order_Date) AS Order_Month,
ROUND(SUM(Profit),2) AS Monthly_Profit
FROM global_superstore_clean
GROUP BY
YEAR(Order_Date),
MONTH(Order_Date)
ORDER BY
Order_Year,
Order_Month;

SELECT
Order_Date,
ROUND(SUM(Sales),2) AS Daily_Sales,
ROUND(
SUM(SUM(Sales)) OVER(
ORDER BY Order_Date
),
2
) AS Running_Total_Sales
FROM global_superstore_clean
GROUP BY Order_Date
ORDER BY Order_Date;

WITH Customer_Sales AS (
SELECT
Customer_Name,
ROUND(SUM(Sales),2) AS Total_Sales
FROM global_superstore_clean
GROUP BY Customer_Name
)
SELECT *
FROM Customer_Sales
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT
Customer_Name,
ROUND(SUM(Sales),2) AS Customer_Lifetime_Value
FROM global_superstore_clean
GROUP BY Customer_Name
ORDER BY Customer_Lifetime_Value DESC;

SELECT
Discount,
ROUND(AVG(Profit),2) AS Average_Profit
FROM global_superstore_clean
GROUP BY Discount
ORDER BY Discount;

SELECT
Product_Name,
Discount,
ROUND(SUM(Profit),2) AS Total_Profit
FROM global_superstore_clean
WHERE Discount > 0.4
GROUP BY Product_Name, Discount
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;

SELECT
Category,
ROUND(SUM(Sales),2) AS Category_Sales,
ROUND(
(SUM(Sales) /
(SELECT SUM(Sales)
FROM global_superstore_clean)
) * 100,
2
) AS Sales_Contribution_Percentage
FROM global_superstore_clean
GROUP BY Category
ORDER BY Sales_Contribution_Percentage DESC;

/*Exporting the cleaned dataset*/
SELECT *
FROM global_superstore_clean
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/cleaned_superstore.csv'
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n';

/*This export doesn't include the headers, so I've manually added the headers in the cleaned csv*/
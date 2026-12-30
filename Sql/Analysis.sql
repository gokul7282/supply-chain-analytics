use Supply_Chain_Shipment_Pricing;
SELECT COUNT(*) AS total_records
FROM scms_cleaned_mysql;

SELECT SUM(Line_Item_Value) AS Total_Sales
FROM scms_cleaned_mysql;

SELECT ROUND(AVG(Line_Item_Value),2) AS Average_Order_Value
FROM scms_cleaned_mysql;

SELECT Country,
ROUND(SUM(Line_Item_Value),2) AS Total_Sales
FROM scms_cleaned_mysql
GROUP BY Country
ORDER BY Total_Sales DESC;

SELECT Product_Group,
ROUND(SUM(Line_Item_Value),2) AS Total_Sales
FROM scms_cleaned_mysql
GROUP BY Product_Group
ORDER BY Total_Sales DESC;

SELECT Vendor,
ROUND(SUM(Line_Item_Value),2) AS Total_Sales
FROM scms_cleaned_mysql
GROUP BY Vendor
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT Shipment_Mode,
COUNT(*) AS Total_Shipments
FROM scms_cleaned_mysql
GROUP BY Shipment_Mode
ORDER BY Total_Shipments DESC;

SELECT Shipment_Mode,
ROUND(AVG(Freight_Cost_USD),2) AS Avg_Freight_Cost
FROM scms_cleaned_mysql
GROUP BY Shipment_Mode;

SELECT Manufacturing_Site,
COUNT(*) AS Total_Orders
FROM scms_cleaned_mysql
GROUP BY Manufacturing_Site
ORDER BY Total_Orders DESC
LIMIT 10;

SELECT Shipment_Year,
Shipment_Month,
ROUND(SUM(Line_Item_Value),2) AS Total_Sales
FROM scms_cleaned_mysql
GROUP BY Shipment_Year, Shipment_Month
ORDER BY Shipment_Year, FIELD(Shipment_Month,'January','February','March','April','May','June','July','August','September','October','November','December');

SELECT Country,
ROUND(SUM(Total_Cost),2) AS Total_Cost
FROM scms_cleaned_mysql
GROUP BY Country
ORDER BY Total_Cost DESC;

SELECT Shipment_Mode,
ROUND(AVG(Freight_Percentage),2) AS Avg_Freight_Percentage
FROM scms_cleaned_mysql
GROUP BY Shipment_Mode;

SELECT ID,
Vendor,
Country,
Line_Item_Value
FROM scms_cleaned_mysql
ORDER BY Line_Item_Value DESC
LIMIT 10;

SELECT Vendor,
SUM(Line_Item_Value) AS Total_Sales,
RANK() OVER (ORDER BY SUM(Line_Item_Value) DESC) AS Sales_Rank
FROM scms_cleaned_mysql
GROUP BY Vendor;

SELECT Product_Group,
COUNT(*) AS Orders,
ROUND(SUM(Line_Item_Value),2) AS Total_Sales,
ROUND(AVG(Line_Item_Value),2) AS Avg_Order_Value
FROM scms_cleaned_mysql
GROUP BY Product_Group
ORDER BY Total_Sales DESC;

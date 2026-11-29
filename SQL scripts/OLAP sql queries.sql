- Sales by Year
SELECT
CalendarYear,
SUM(f.SalesAmount) as TotalSales,
SUM(f.OrderQuantity) as TotalQuantity,
COUNT(DISTINCT f.SalesOrderNumber) as OrderCount
FROM FactInternetSales f
JOIN DimDate d 
ON f.OrderDateKey = d.DateKey
GROUP BY d.CalendarYear
ORDER BY d.CalendarYear;

--Sales by Year and Quarter
SELECT
d.CalendarYear,
d.CalendarQuarter,
SUM(f.SalesAmount) as TotalSales
FROM FactInternetSales f
JOIN DimDate d
ON f.OrderDateKey = d.DateKey
GROUP BY d.CalendarYear, d.CalendarQuarter
ORDER BY d.CalendarYear, d.CalendarQuarter;

--Sales by Year and Month
SELECT
d.CalendarYear,
d.MonthNumberofYear,
d.EnglishMonthName,
SUM(f.SalesAmount) As TotalSales
FROM FactInternetSales f
JOIN DimDate d
On f.OrderDateKey = d.DateKey
GROUP BY d.CalendarYear, d.MonthNumberofYear, d.EnglishMonthName
ORDER BY d.CalendarYear, d.MonthNumberofYear, d.EnglishMonthName;

--Product Hierarchy Drill-down
SELECT
pc.EnglishProductCategoryName as Category,
psc.EnglishProductSubCategoryName as Subcategory,
p.EnglishProductName as Product,
SUM(f.SalesAmount) as TotalSales,
SUM(f.OrderQuantity) as Quantity
FROM FactInternetSales f
JOIN DimProduct p
ON f.ProductKey = p.ProductKey
JOIN DimProductSubcategory psc
ON p.ProductSubcategoryKey = psc.ProductSubcategoryKey
JOIN DimProductCategory pc
ON psc.ProductCategoryKey = pc.ProductCategoryKey
GROUP BY pc.EnglishProductCategoryName, psc.EnglishProductSubCategoryName, p.EnglishProductName
ORDER BY TotalSales DESC;

-- Sales by Customer Geography
SELECT
g.EnglishCountryRegionName,
g.City,
g.StateProvinceName,
SUM(f.SalesAmount) as TotalSales
FROM FactInternetSales f
JOIN DimCustomer c
ON f.CustomerKey = c.CustomerKey
JOIN DimGeography g
ON g.GeographyKey = c.GeographyKey
GROUP BY g.EnglishCountryRegionName,
g.City,
g.StateProvinceName
ORDER BY TotalSales DESC;

-- Year over Year Growth
With YoY_TotalSales AS(
SELECT
CalendarYear,
SUM(f.SalesAmount) as TotalSales
FROM FactInternetSales f
LEFT JOIN DimDate d
ON f.OrderDateKey = d.DateKey
LEFT JOIN DimProduct p
ON p.ProductKey = f.ProductKey
GROUP BY CalendarYear
), Difference_Sales AS (
SELECT
CalendarYear,
TotalSales,
LAG(TotalSales) OVER(ORDER BY CalendarYear) as PreviousSales,
TotalSales - LAG(TotalSales) OVER(ORDER BY CalendarYear)  as Difference
FROM YoY_TotalSales
)

SELECT
CalendarYear,
TotalSales,
Difference,
PreviousSales,
CAST(Difference/PreviousSales as DECIMAL(10,2)) as GrowthRate
FROM Difference_Sales
ORDER BY CalendarYear;

-- Alternative
WITH YearlySales AS (
    SELECT 
        d.CalendarYear,
        SUM(f.SalesAmount) AS TotalSales
    FROM FactInternetSales f
    JOIN DimDate d ON f.OrderDateKey = d.DateKey
    GROUP BY d.CalendarYear
)
SELECT 
    curr.CalendarYear,
    curr.TotalSales AS CurrentYearSales,
    prev.TotalSales AS PreviousYearSales,
    curr.TotalSales - prev.TotalSales AS YoYChange,
    CASE 
        WHEN prev.TotalSales = 0 THEN NULL
        ELSE ROUND((curr.TotalSales - prev.TotalSales) * 100.0 / prev.TotalSales, 2)
    END AS YoYGrowthPct
FROM YearlySales curr
LEFT JOIN YearlySales prev ON curr.CalendarYear = prev.CalendarYear + 1
ORDER BY curr.CalendarYear;

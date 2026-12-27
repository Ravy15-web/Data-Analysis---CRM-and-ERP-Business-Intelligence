

--KPI: Sales Variance (per division)
SELECT
t.division,
SUM(sales) as total_sales,
t.target,
SUM(sales) - t.target as sales_variance
FROM silver.candy_sales s
LEFT JOIN silver.candy_targets t
ON t.division = s.division
GROUP BY t.target, t.division
ORDER BY SUM(sales) - t.target DESC

--KPI: Total Gross Profit
WITH grossprofit_cte AS (
SELECT 
gross_profit,
units,
gross_profit*units as total_gross_profit
FROM silver.candy_sales)

SELECT SUM(total_gross_profit) as total_gross_profit
FROM grossprofit_cte

-- Average sales per month
SELECT YEAR(sales_date) AS yr, MONTH(sales_date) AS mth, AVG(1.0 * sales) AS avg_sales
FROM dbo.sales WHERE is_open = 1
GROUP BY YEAR(sales_date), MONTH(sales_date) ORDER BY yr, mth;

-- Average sales per weekday (1 = Monday)
SELECT day_of_week, COUNT(*) AS days, AVG(1.0 * sales) AS avg_sales
FROM dbo.sales WHERE is_open = 1
GROUP BY day_of_week ORDER BY day_of_week;

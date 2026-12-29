-- how do sales change by month, and which weekday sells most?

-- Average sales per month
SELECT YEAR(sales_date) AS yr, MONTH(sales_date) AS mth, AVG(1.0 * sales) AS avg_sales
FROM dbo.sales WHERE is_open = 1
GROUP BY YEAR(sales_date), MONTH(sales_date) ORDER BY yr, mth;

-- Average sales per weekday (1 = Monday)
SELECT day_of_week, COUNT(*) AS days, AVG(1.0 * sales) AS avg_sales
FROM dbo.sales WHERE is_open = 1
GROUP BY day_of_week ORDER BY day_of_week;


/*========================================================================================================================================
Findings:-
- December is the peak. In both 2013 and 2014 it averaged about 8,600, roughly 25–29% above the average of the other months that year.
- Sales are growing slowly. Comparing January to July, the monthly averages rose about 3% in 2014 and again in 2015.
- Spring peaks move. March was high in 2013 and April in 2014, possibly because of Easter. We'll need to test that.
=========================================================================================================================================*/

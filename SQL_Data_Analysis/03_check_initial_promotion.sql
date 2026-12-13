SELECT day_of_week, promo, COUNT(*) AS days, AVG(1.0 * sales) AS avg_sales
FROM dbo.sales
WHERE is_open = 1
GROUP BY day_of_week, promo
ORDER BY day_of_week, promo;

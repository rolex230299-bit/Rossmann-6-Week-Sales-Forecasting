SELECT state_holiday, school_holiday,
       COUNT(*) AS days, AVG(1.0 * sales) AS avg_sales
FROM dbo.sales
WHERE is_open = 1
GROUP BY state_holiday, school_holiday
ORDER BY state_holiday, school_holiday;

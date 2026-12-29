-- check holidays

SELECT state_holiday, school_holiday,
       COUNT(*) AS days, AVG(1.0 * sales) AS avg_sales
FROM dbo.sales
WHERE is_open = 1
GROUP BY state_holiday, school_holiday
ORDER BY state_holiday, school_holiday;


/*====================================================================================================================================================================
Findings;-
 - State holidays have very few open days. There are only 694 public holiday, 145 Easter and 71 Christmas store-days.
   The stores that stay open may be unusual ones, so their higher averages don't show that holidays raise sales.
- Ignore the 34,781 figure for now. It comes from just 6 store-days, so it's far too small a group to generalize from. We can inspect those rows during cleaning.
======================================================================================================================================================================*/

-- check whether the uplift differs by store type:

SELECT s.store_type, f.promo,
       COUNT(*) AS days, AVG(1.0 * f.sales) AS avg_sales
FROM dbo.sales f
JOIN dbo.stores s ON s.store_id = f.store_id
WHERE f.is_open = 1 AND f.day_of_week <= 5
GROUP BY s.store_type, f.promo
ORDER BY s.store_type, f.promo;

/*====================================================================================================================================================================
Findings:-
 - Type b sells the most but has the smallest uplift. It's also a small group, with only about 11,000 store-days, so be careful about drawing conclusions from it.
 - Types a, c and d behave similarly, with uplifts of about 38–42%.
========================================================================================================================================================================*/

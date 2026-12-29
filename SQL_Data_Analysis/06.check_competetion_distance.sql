-- check, competition distance

WITH a AS (
    SELECT store_id, AVG(1.0 * sales) AS avg_sales
    FROM dbo.sales WHERE is_open = 1 GROUP BY store_id
),
q AS (
    SELECT NTILE(4) OVER (ORDER BY s.competition_distance) AS quartile,
           s.competition_distance, a.avg_sales
    FROM dbo.stores s JOIN a ON a.store_id = s.store_id
    WHERE s.competition_distance IS NOT NULL
)
SELECT quartile, MIN(competition_distance) AS min_m, MAX(competition_distance) AS max_m,
       COUNT(*) AS store_count, AVG(avg_sales) AS avg_daily_sales
FROM q GROUP BY quartile ORDER BY quartile;


/*=================================================================================================================================
Findings:-
 Stores closest to a competitor (within about 710 m) sell about 7–9% more than the other groups, which are all similar.
 Busy locations probably attract both customers and competitors, but this data doesn't prove that. It's still a useful feature.
====================================================================================================================================*/

-- checking promotions, which may partly explain why Monday is high

SELECT day_of_week, promo, COUNT(*) AS days, AVG(1.0 * sales) AS avg_sales
FROM dbo.sales
WHERE is_open = 1
GROUP BY day_of_week, promo
ORDER BY day_of_week, promo;


/*====================================================================================================================
  Findings:-
 - Monday's lead comes largely from promotions. Without one, Monday averages 6,223, slightly below Friday's 6,344.
 - The uplift shrinks through the week. The model should capture how promotion and weekday work together.
 - There are no weekend promotions in this data, so it can't tell you how one would perform. 
  ===================================================================================================================*/

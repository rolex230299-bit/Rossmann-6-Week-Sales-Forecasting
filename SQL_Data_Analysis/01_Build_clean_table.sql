-- Build clean tables from the files you imported in SSMS.
-- First select your database in the SSMS toolbar dropdown.
-- If your store table is really named dbo.strore, change dbo.store below.

DROP TABLE IF EXISTS dbo.sales, dbo.stores;

SELECT
    CAST(Store AS INT)            AS store_id,
    CAST([Date] AS DATE)          AS sales_date,
    CAST(DayOfWeek AS TINYINT)    AS day_of_week,
    CAST(Sales AS INT)            AS sales,
    CAST(Customers AS INT)        AS customers,
    CAST([Open] AS BIT)           AS is_open,
    CAST(Promo AS BIT)            AS promo,
    CAST(REPLACE(CONVERT(VARCHAR(10), StateHoliday), '"', '') AS CHAR(1)) AS state_holiday,
    CAST(SchoolHoliday AS BIT)    AS school_holiday
INTO dbo.sales
FROM dbo.train;

SELECT
    CAST(Store AS INT)  AS store_id,
    REPLACE(CONVERT(VARCHAR(5), StoreType), '"', '')  AS store_type,
    REPLACE(CONVERT(VARCHAR(5), Assortment), '"', '') AS assortment,
    TRY_CAST(CompetitionDistance AS INT)       AS competition_distance,
    TRY_CAST(CompetitionOpenSinceMonth AS INT) AS competition_month,
    TRY_CAST(CompetitionOpenSinceYear AS INT)  AS competition_year,
    CAST(Promo2 AS BIT)                        AS promo2,
    TRY_CAST(Promo2SinceWeek AS INT)           AS promo2_week,
    TRY_CAST(Promo2SinceYear AS INT)           AS promo2_year,
    NULLIF(CONVERT(VARCHAR(50), PromoInterval), '') AS promo_interval
INTO dbo.stores
FROM dbo.store;

-- Checks
SELECT COUNT(*) AS sales_rows, COUNT(DISTINCT store_id) AS store_count,
       MIN(sales_date) AS first_date, MAX(sales_date) AS last_date
FROM dbo.sales;

SELECT COUNT(*) AS store_rows FROM dbo.stores;

SELECT store_id, sales_date, COUNT(*) AS copies   -- should return nothing
FROM dbo.sales
GROUP BY store_id, sales_date
HAVING COUNT(*) > 1;

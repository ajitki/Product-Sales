/*

	Monthly Sales Trend Analysis – Summarize sales per month to identify trends.
*/

--Select * from TeamProject_ProductPerformance.gold.FactSales;
/*SELECT
    DateKey,
    --SalesAmount,
    SUM(SalesAmount) AS TotalRevenue
        from TeamProject_ProductPerformance.gold.FactSales
        GROUP BY DateKey
ORDER BY DateKey;*/

SELECT
    LEFT(CAST(DateKey AS VARCHAR), 6) AS YearMonth,
    SUM(SalesAmount) AS TotalRevenue
FROM TeamProject_ProductPerformance.gold.FactSales
GROUP BY
    LEFT(CAST(DateKey AS VARCHAR), 6)
ORDER BY
    YearMonth;
        
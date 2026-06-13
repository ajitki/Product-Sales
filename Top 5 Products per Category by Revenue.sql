/*
	Top 5 Products per Category by Revenue – Identify the highest earning products per category.
*/


WITH ProductRevenue AS
(
    SELECT
        c.CategoryName,
        p.ProductName,
        SUM(s.SalesAmount) AS TotalRevenue
    FROM gold.DimProduct AS p
    INNER JOIN gold.FactSales AS s
        ON p.ProductKey = s.ProductKey
    INNER JOIN gold.DimCategory AS c
        ON p.CategoryKey = c.CategoryKey
    GROUP BY
        c.CategoryName,
        p.ProductName
),
RankedProducts AS
(
    SELECT
        CategoryName,
        ProductName,
        TotalRevenue,
        ROW_NUMBER() OVER
        (
            PARTITION BY CategoryName
            ORDER BY TotalRevenue DESC
        ) AS RankNo
    FROM ProductRevenue
)
SELECT
    CategoryName,
    ProductName,
    TotalRevenue,
    RankNo
FROM RankedProducts
WHERE RankNo <= 5
ORDER BY
    CategoryName,
    RankNo;
	



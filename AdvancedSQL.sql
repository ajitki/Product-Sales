/*Example 1: Ranking Products by Revenue*/
SELECT 
    p.ProductName,
    SUM(SalesAmount) AS TotalRevenue,
    DENSE_RANK() OVER (ORDER BY SUM(SalesAmount) DESC) AS RevenueRank
FROM gold.FactSales s
INNER JOIN gold.DimProduct p
    ON s.ProductKey = p.ProductKey

    GROUP By p.ProductName;
    --ORDER BY(TotalRevenue) DESC;
    SELECT 
    p.ProductName,
    SUM(SalesAmount) AS TotalRevenue,
    RANK() OVER (ORDER BY SUM(SalesAmount) DESC) AS RevenueRank
FROM gold.FactSales s
INNER JOIN gold.DimProduct p
    ON s.ProductKey = p.ProductKey

    GROUP By p.ProductName;

/*
    Show ranking in each categoty as well.
*/

SELECT 
p.CategoryKey,
    p.ProductName,
    SUM(SalesAmount) AS TotalRevenue,
    --DENSE_RANK() OVER (ORDER BY SUM(SalesAmount) DESC, Partition) AS RevenueRank,

    DENSE_RANK() OVER (
    PARTITION BY p.CategoryKey
    ORDER BY SUM(SalesAmount) DESC
    ) AS RevenueRank
    

FROM gold.FactSales s
INNER JOIN gold.DimProduct p
    ON s.ProductKey = p.ProductKey

    
    GROUP By p.ProductName,
    p.CategoryKey
    Order By p.CategoryKey, RevenueRank;


/*
    Show ranking in each categoty and product with 2nd ranking.
*/



    WITH SecondRankingProucts AS
(
    SELECT 
    p.ProductName,
    SUM(SalesAmount) AS TotalRevenue,
    --DENSE_RANK() OVER (ORDER BY SUM(SalesAmount) DESC, Partition) AS RevenueRank,

    DENSE_RANK() OVER (
    PARTITION BY p.CategoryKey
    ORDER BY SUM(SalesAmount) DESC
    ) AS RevenueRank,
    p.CategoryKey

FROM gold.FactSales s
INNER JOIN gold.DimProduct p
    ON s.ProductKey = p.ProductKey

    
    GROUP By p.ProductName, p.CategoryKey
)

    SELECT *
    FROM SecondRankingProucts
    Where RevenueRank = 2;

/*
    Store Procudure to get Rank based product name and that too category wise..
*/
IF EXISTS (
    SELECT 1
    FROM sys.procedures
    WHERE name = 'UserInputRanking1'
      AND schema_id = SCHEMA_ID('dbo')
)
BEGIN
    DROP PROCEDURE dbo.UserInputRanking1
END
Go

CREATE PROCEDURE UserInputRanking1
    @UserInputRanking1 Int
AS
BEGIN
    WITH SecondRankingProucts AS
(
    SELECT 
    p.ProductName,
    SUM(SalesAmount) AS TotalRevenue,
    --DENSE_RANK() OVER (ORDER BY SUM(SalesAmount) DESC, Partition) AS RevenueRank,

    DENSE_RANK() OVER (
    PARTITION BY p.CategoryKey
    ORDER BY SUM(SalesAmount) DESC
    ) AS RevenueRank,
    p.CategoryKey

FROM gold.FactSales s
INNER JOIN gold.DimProduct p
    ON s.ProductKey = p.ProductKey

    
    GROUP By p.ProductName, p.CategoryKey
)

    SELECT *
    FROM SecondRankingProucts
    Where RevenueRank = @UserInputRanking1;
END;

EXEC UserInputRanking1
    @UserInputRanking1 = 3;


/*Example 2: Running Total Sales*/
SELECT
    SalesDate,
    SUM(SalesAmount) AS DailySales,
    SUM(SUM(SalesAmount)) OVER (ORDER BY SalesDate) AS RunningTotal
FROM Sales
GROUP BY SalesDate;
/*Example 3: Top Products in Each Category*/
WITH ProductRevenue AS (
    SELECT
        CategoryName,
        ProductName,
        SUM(SalesAmount) AS TotalRevenue,
        ROW_NUMBER() OVER (
            PARTITION BY CategoryName
            ORDER BY SUM(SalesAmount) DESC
        ) AS rn
    FROM Sales
    GROUP BY CategoryName, ProductName
)

SELECT *
FROM ProductRevenue
WHERE rn <= 3;
/*Example 4: Comparing Current and Previous Sales*/
SELECT
    SalesDate,
    SalesAmount,
    LAG(SalesAmount) OVER (ORDER BY SalesDate) AS PreviousSales
FROM Sales;
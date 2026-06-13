/*
1. ROW_NUMBER() → Add row numbers

Scenario:
“Show sales with row numbers.”

*/
Select *
From gold.FactSales;

SELECT
    SalesID,
    ProductID,
    Quantity,
    ROW_NUMBER() OVER (ORDER BY SalesID) AS RowNum
FROM bronze.Sales;

/*
“Give row number based on highest quantity sold.”
*/

SELECT
    SalesID,
    Quantity,
    ROW_NUMBER() OVER (ORDER BY Quantity DESC) AS RowNum
FROM bronze.Sales;
/*
2. RANK() → Rank highest quantity sales

Scenario:
“Rank sales based on quantity.”
*/

SELECT
    SalesID,
    Quantity,
    RANK() OVER (ORDER BY Quantity DESC) AS RankNumber
FROM bronze.Sales;
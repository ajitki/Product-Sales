/*
Inner Join..
“Show sales with product names.”
*/
SELECT
    s.SalesID,
    p.ProductName,
    s.Quantity
FROM bronze.Sales s
INNER JOIN bronze.Product p
    ON s.ProductID != p.ProductID


    Select * from bronze.Sales;
    Select * from bronze.Product;



/* Left Join...
    “Show all products, even if they have never been sold.”
*/

SELECT
    p.ProductID,
    p.ProductName,
    s.SalesID,
    s.Quantity
FROM bronze.Product p
LEFT JOIN bronze.Sales s
    ON p.ProductID = s.ProductID;


/* Right Join...
    “Show all sales with product names, but keep every sale.”
*/

SELECT
    p.ProductName,
    p.ProductID,
    s.SalesID,
    s.Quantity
FROM bronze.Product p
RIGHT JOIN bronze.Sales s
    ON p.ProductID = s.ProductID;
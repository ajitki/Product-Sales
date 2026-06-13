/* Where Clause..
- Basic,
- Comparison,
- AND, OR
- Between
- IN
- “Find all sales where quantity is greater than 2 and unit price is less than 50.”
*/

SELECT *
FROM gold.FactSales
Where Quantity >= 2 AND UnitPrice < 50;

Select *
From gold.DimProduct
Where CategoryKey IN(1, 2,3); 

Select SUM(SalesAmount) as TotalSales, 
S.ProductKey 
From gold.FactSales as S
JOIN gold.DimProduct as P
ON  P.ProductKey = S.ProductKey
Where P.CategoryKey IN(1,2,3)
Group By S.ProductKey;

Select P.ProductName,
SUM(SalesAmount) as TotalSales
From gold.FactSales as S
JOIN gold.DimProduct as P
ON  P.ProductKey = S.ProductKey
Where P.CategoryKey IN(1,2,3)
Group By P.ProductName
HAVING SUM(SalesAmount) > 50000;

Select P.ProductName,
SUM(SalesAmount) as TotalSales
From gold.FactSales as S
JOIN gold.DimProduct as P
ON  P.ProductKey = S.ProductKey
Where P.CategoryKey IN(1,2,3)
Group By P.ProductName
HAVING SUM(SalesAmount) > 50000
Order By TotalSales DESC;









Select * 
from bronze.Region
Where RegionName='North'

Select *
from gold.FactSales
Where Quantity > 2
OR UnitPrice <55;


Select *
from bronze.Region
Where RegionName IN('North','South','West');
Select *
from gold.FactSales
Where UnitPrice BETWEEN 20 AND 77;
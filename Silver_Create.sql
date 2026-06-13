/* 03_silver_clean_transform.sql
- Creates Silver tables (cleaned/standardised + constraints)
- Uses proper key mapping tables (no correlated subqueries)
- Preserves raw SalesID via BronzeSalesID for stable mapping
- Logs DQ counts */
USE TeamProject_ProductPerformance;
GO
SET NOCOUNT ON;
-- Drop Silver tables in dependency order
IF OBJECT_ID('silver.Sales','U') IS NOT NULL DROP TABLE silver.Sales;
IF OBJECT_ID('silver.Customer','U') IS NOT NULL DROP TABLE silver.Customer;
IF OBJECT_ID('silver.Product','U') IS NOT NULL DROP TABLE silver.Product;
IF OBJECT_ID('silver.Category','U') IS NOT NULL DROP TABLE silver.Category;
IF OBJECT_ID('silver.Region','U') IS NOT NULL DROP TABLE silver.Region;
GO
-- Silver: Category
CREATE TABLE silver.Category (
CategoryKey INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_silver_Category PRIMARY KEY,
CategoryCode NVARCHAR(20) NOT NULL,
CategoryName NVARCHAR(100) NOT NULL,
CONSTRAINT UQ_silver_Category UNIQUE (CategoryCode)
);
-- Silver: Region
CREATE TABLE silver.Region (
RegionKey INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_silver_Region PRIMARY KEY,
RegionCode NVARCHAR(10) NOT NULL,
RegionName NVARCHAR(100) NOT NULL,
CONSTRAINT UQ_silver_Region UNIQUE (RegionCode)
);
-- Silver: Product
CREATE TABLE silver.Product (
ProductKey INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_silver_Product PRIMARY KEY,
CategoryKey INT NOT NULL,
ProductCode NVARCHAR(20) NOT NULL,
ProductName NVARCHAR(100) NOT NULL,
CONSTRAINT UQ_silver_Product UNIQUE (ProductCode),
CONSTRAINT FK_silver_Product_Category FOREIGN KEY (CategoryKey) REFERENCES
silver.Category(CategoryKey)
);
-- Silver: Customer
CREATE TABLE silver.Customer (
CustomerKey INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_silver_Customer PRIMARY KEY,
RegionKey INT NOT NULL,
CustomerCode NVARCHAR(25) NOT NULL,
CustomerName NVARCHAR(100) NOT NULL,
CONSTRAINT UQ_silver_Customer UNIQUE (CustomerCode),
CONSTRAINT FK_silver_Customer_Region FOREIGN KEY (RegionKey) REFERENCES silver.Region(RegionKey)
);
-- Silver: Sales (preserve BronzeSalesID)
CREATE TABLE silver.Sales (
SalesKey INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_silver_Sales PRIMARY KEY,
BronzeSalesID INT NOT NULL,
ProductKey INT NOT NULL,
RegionKey INT NOT NULL,
CustomerKey INT NOT NULL,
SalesDateTime DATETIME2(0) NOT NULL,
Quantity INT NOT NULL,
UnitPrice DECIMAL(10,2) NOT NULL,
SalesAmount AS (Quantity * UnitPrice) PERSISTED,
CONSTRAINT UQ_silver_Sales_Bronze UNIQUE (BronzeSalesID),
CONSTRAINT FK_silver_Sales_Product FOREIGN KEY (ProductKey) REFERENCES silver.Product(ProductKey),
CONSTRAINT FK_silver_Sales_Region FOREIGN KEY (RegionKey) REFERENCES silver.Region(RegionKey),
CONSTRAINT FK_silver_Sales_Customer FOREIGN KEY (CustomerKey) REFERENCES
silver.Customer(CustomerKey)
);
GO
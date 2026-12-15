
-- Create the table for candy_distributor_data_dictionary
IF OBJECT_ID ('bronze.candy_distributor_data_dictionary', 'U') IS NOT NULL
	DROP TABLE bronze.candy_distributor_data_dictionary
CREATE TABLE bronze.candy_distributor_data_dictionary (
Table1 NVARCHAR(50),
Field NVARCHAR(50),
_Description NVARCHAR(200)
);

-- Create the table for Candy_Factories
IF OBJECT_ID ('bronze.Candy_Factories', 'U') IS NOT NULL
	DROP TABLE bronze.Candy_Factories
CREATE TABLE bronze.Candy_Factories (
Factory NVARCHAR(50),
Latitude NUMERIC(10,6),
Longitude NUMERIC(10,6)
);

--Create the table for candy_products
IF OBJECT_ID ('bronze.Candy_Products', 'U') IS NOT NULL
	DROP TABLE bronze.Candy_Products
CREATE TABLE bronze.Candy_Products (
Division NVARCHAR(100),
ProductName NVARCHAR(100),
Factory NVARCHAR(100),
ProductID NVARCHAR(100),
UnitPrice NUMERIC(10,2),
UnitCost NUMERIC(10,2)
);

--Create the table for Candy_Sales
IF OBJECT_ID ('bronze.Candy_Sales', 'U') IS NOT NULL
	DROP TABLE bronze.Candy_Sales
CREATE TABLE bronze.Candy_Sales (
RowID INT,
OrderID NVARCHAR(50),
OrderDate DATE,
ShipDate DATE,
ShipMode NVARCHAR(50),
CustomerID NVARCHAR(50),
CountryRegion NVARCHAR(50),
City NVARCHAR(50),
StateProvince NVARCHAR(50),
PostalCode NVARCHAR(50),
Division NVARCHAR(50),
Region NVARCHAR(50),
ProductID NVARCHAR(50),
ProductName NVARCHAR(50),
Sales NUMERIC(10,2),
Units NUMERIC(10,2),
GrossProfit NUMERIC(10,2),
Cost NUMERIC(10,2)
);

--Create the table for Candy_Targets
IF OBJECT_ID ('bronze.Candy_Targets', 'U') IS NOT NULL
	DROP TABLE bronze.Candy_Targets
CREATE TABLE bronze.Candy_Targets (
Division NVARCHAR(50),
Target INT
);

--Create the table for uszips
IF OBJECT_ID ('bronze.uszips', 'U') IS NOT NULL
	DROP TABLE bronze.uszips
CREATE TABLE bronze.uszips (
zip NVARCHAR(50),
lat NVARCHAR(50),
lng NVARCHAR(50),
city NVARCHAR(50),
state_id NVARCHAR(50),
state_name NVARCHAR(50),
zcta NVARCHAR(50),
parent_zcta NVARCHAR(50),
_population NVARCHAR(50),
density NVARCHAR(50),
county_fips NVARCHAR(50),
county_name NVARCHAR(50),
county_weights NVARCHAR(150),
county_names_all NVARCHAR(50),
county_fips_all NVARCHAR(50),
imprecise NVARCHAR(50),
military NVARCHAR(50),
timezone NVARCHAR(50)
);

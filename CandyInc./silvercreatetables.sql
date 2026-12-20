--DDL for cleaned candy_factories
IF OBJECT_ID ('silver.candy_factories', 'U') IS NOT NULL
	DROP TABLE silver.candy_factories
CREATE TABLE silver.candy_factories (
factory NVARCHAR(50),
latitude NUMERIC(10,6),
Longitude NUMERIC(10,6),
dwh_create_date DATETIME2 DEFAULT GETDATE()
);

--DDL for cleaned candy_products
IF OBJECT_ID ('silver.candy_products', 'U') IS NOT NULL
	DROP TABLE silver.candy_products
CREATE TABLE silver.candy_products (
division NVARCHAR(50),
product_name NVARCHAR(50),
factory NVARCHAR(50),
product_id NVARCHAR(50),
unit_price NUMERIC(10,2),
unit_cost NUMERIC(10,2),
dwh_create_date DATETIME2 DEFAULT GETDATE()
);

--DDL for cleaned candy_sales
IF OBJECT_ID ('silver.candy_sales', 'U') IS NOT NULL
	DROP TABLE silver.candy_sales
CREATE TABLE silver.candy_sales (
row_id NVARCHAR(50),
order_id NVARCHAR(50),
order_date DATE,
ship_date DATE,
ship_mode NVARCHAR(50),
customer_id NVARCHAR(50),
country NVARCHAR(50),
city NVARCHAR(50),
state_province NVARCHAR(50),
postal_code NVARCHAR(50),
division NVARCHAR(50),
region NVARCHAR(50),
product_id NVARCHAR(50),
product_name NVARCHAR(50),
sales NUMERIC(10,2),
units NUMERIC(10,2),
gross_profit NUMERIC(10,2),
cost NUMERIC(10,2),
dwh_create_date DATETIME2 DEFAULT GETDATE()
);

--DDL for cleaned candy_targets
IF OBJECT_ID ('silver.candy_targets', 'U') IS NOT NULL
	DROP TABLE silver.candy_targets
CREATE TABLE silver.candy_targets (
division NVARCHAR(50),
target INT,
dwh_create_date DATETIME2 DEFAULT GETDATE()
);

--DDL fir cleaned uszips
IF OBJECT_ID ('silver.uszips', 'U') IS NOT NULL
	DROP TABLE silver.uszips
CREATE TABLE silver.uszips (
zip INT,
lat NUMERIC(10,5),
lng NUMERIC(10,5),
city NVARCHAR(50),
state_id NVARCHAR(50),
state_name NVARCHAR(50),
zcta NVARCHAR(50),
_population NVARCHAR(50),
density NVARCHAR(50),
county_fips NVARCHAR(50),
county_name NVARCHAR(50),
county_weights NVARCHAR(50),
county_names_all NVARCHAR(50),
county_fips_all NVARCHAR(50),
imprecise NVARCHAR(50),
military NVARCHAR(50),
timezone NVARCHAR(50),
dwh_create_date DATETIME2 DEFAULT GETDATE()
);

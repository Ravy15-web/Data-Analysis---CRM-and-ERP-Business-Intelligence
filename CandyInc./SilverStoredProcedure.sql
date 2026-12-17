/*Script purpose: This is a stored procedure that performs data cleansing from the bronze layer.
Silver load procedure name: silver.CandyInc */

CREATE OR ALTER PROCEDURE silver.load_silver AS
BEGIN
    DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
    BEGIN TRY
        SET @batch_start_time = GETDATE();
        PRINT '================================================';
        PRINT 'Loading Silver Layer';
        PRINT '================================================';

        PRINT '------------------------------------------------';
        PRINT 'Loading CRM Tables';
        PRINT '------------------------------------------------';
          SET @start_time = GETDATE();
              PRINT '>> Truncating Table: silver.Candy_Sales';
              TRUNCATE TABLE silver.Candy_Sales;
              PRINT '>> Inserting Data Into: silver.Candy_Sales';
      				INSERT INTO silver.Candy_Sales (
                    SELECT
                    RowID as row_id,
                    OrderID as order_id,
                    OrderDate as order_date,
                    ShipDate as ship_date,
                    ShipMode as ship_mode,
                    CustomerID as customer_id,
                    CountryRegion as country,
                    City as city,
                    StateProvince as state_province,
                    PostalCode as postal_code,
                    Division as division,
                    Region as region,
                    ProductID as product_id,
                    ProductName as product_name,
                    Sales as sales,
                    Units as units,
                    GrossProfit as gross_profit,
                    Cost as cost
                    FROM bronze.Candy_Sales
                    WHERE RowID IS NOT NULL

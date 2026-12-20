/*Script purpose: This is a stored procedure that performs data cleansing from the bronze layer.
Silver load procedure name: silver.CandyInc */

CREATE OR ALTER PROCEDURE silver.CandyInc AS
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
--1st Table
          SET @start_time = GETDATE();
              PRINT '>> Truncating Table: silver.candy_sales';
              TRUNCATE TABLE silver.candy_sales;
              PRINT '>> Inserting Data Into: silver.candy_sales';
      				INSERT INTO silver.candy_sales (
						row_id,
						order_id,
						order_date,
						ship_date,
						ship_mode,
						customer_id,
						country,
						city,
						state_province,
						postal_code,
						division,
						region,
						product_id,
						product_name,
						sales,
						units,
						gross_profit,
						cost )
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

        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

-- 2nd Table
		SET @start_time = GETDATE();
			PRINT '>> Truncating Table: silver.candy_products';
			TRUNCATE TABLE silver.candy_products;
			PRINT '>> Inserting Data Into: silver.candy_products';
				INSERT INTO silver.candy_products (
					division,
					product_name,
					factory,
					product_id,
					unit_price,
					unit_cost
					)
					SELECT
					Division as division,
					ProductName as product_name,
					Factory as factory,
					ProductID as product_id,
					UnitPrice as unit_price,
					UnitCost as unit_cost
					FROM bronze.Candy_Products;
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		 PRINT '>> -------------';
--3rd Table
		SET @start_time = GETDATE();
			PRINT '>> Truncating Table: silver.candy_factories';
			TRUNCATE TABLE silver.candy_factories;
			PRINT '>> Inserting Data Into: candy_factories';
				INSERT INTO silver.candy_factories (
					factory,
					latitude,
					longitude
					)
					SELECT
					Factory as factory,
					Latitude as latitude,
					Longitude as longitude
					FROM bronze.Candy_Factories;
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		 PRINT '>> -------------';
		SET @batch_end_time = GETDATE();
--4th Table
		SET @start_time = GETDATE();
			PRINT '>> Truncating Table: silver.candy_targets';
			TRUNCATE TABLE silver.candy_targets;
			PRINT '>> Inserting Data Into: candy_targets';
				INSERT INTO silver.candy_targets (
					division,
					_target
					)
					SELECT
					Division as division,
					Target as _target
					FROM bronze.Candy_Targets;
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		 PRINT '>> -------------';
--5th Table
		SET @start_time = GETDATE();
			PRINT '>> Truncating Table: silver.uszips';
			TRUNCATE TABLE silver.uszips;
			PRINT '>> Inserting Data Into: uszips';
				INSERT INTO silver.uszips (
					zip,
					lat,
					lng,
					city,
					state_id,
					state_name,
					_population,
					density,
					county_fips,
					county_name,
					county_names_all,
					timezone
					)
					SELECT
					zip,
					lat,
					lng,
					city,
					state_id,
					state_name,
					_population,
					density,
					county_fips,
					county_name,
					county_names_all,
					timezone
					FROM bronze.uszips;
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		 PRINT '>> -------------';

        PRINT '=========================================='
        PRINT 'Loading Silver Layer is Completed';
        PRINT '   - Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
        PRINT '=========================================='

    END TRY
    BEGIN CATCH
        PRINT '=========================================='
        PRINT 'ERROR OCCURRED DURING LOADING SILVER LAYER'
        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Number: ' + CAST (ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error State: ' + CAST (ERROR_STATE() AS NVARCHAR);
        PRINT '=========================================='
    END CATCH
END

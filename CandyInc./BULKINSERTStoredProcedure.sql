/* Stored Procedure using BULK INSERT, adjusted with CodePage - 65001 due to UTF-8 with BOM csv. file format. Also, added a FIELDQUOTE specific for the last table */


CREATE OR ALTER PROCEDURE bronze.CandyInc AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	BEGIN TRY
		SET @batch_start_time = GETDATE();
		PRINT '=======================================';
		PRINT 'Loading Bronze Layer';
		PRINT '=======================================';

		PRINT '---------------------------------------';
		PRINT 'Loading CRM Tables';
		PRINT '---------------------------------------';

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: candy_distributor_data_dictionary';
		TRUNCATE TABLE bronze.candy_distributor_data_dictionary;
	
		PRINT '>> Inserting Data Into:candy_distributor_data_dictionary';
		BULK INSERT bronze.candy_distributor_data_dictionary
		FROM 'C:\SQLData\Candy\candy_distributor_data_dictionary.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			CODEPAGE = '65001',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Total Load Duration: ' + CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> ------------';

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: Candy_Factories.csv';
		TRUNCATE TABLE bronze.Candy_Factories;

		PRINT '>> Inserting Data Into:Candy_Factories.csv';
		BULK INSERT bronze.Candy_Factories
		FROM 'C:\SQLData\Candy\Candy_Factories.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> ------------';

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: Candy_Products';
		TRUNCATE TABLE bronze.Candy_Products;
	
		PRINT '>> Inserting Data Into:Candy_Products';
		BULK INSERT bronze.Candy_Products
		FROM 'C:\SQLData\Candy\Candy_Products.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> ------------';

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: Candy_Sales';
		TRUNCATE TABLE bronze.Candy_Sales;

		PRINT '>> Inserting Data Into:Candy_Sales';
		BULK INSERT bronze.Candy_Sales
		FROM 'C:\SQLData\Candy\Candy_Sales.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> ------------';

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: Candy_Targets';
		TRUNCATE TABLE bronze.Candy_Targets;

		PRINT '>> Inserting Data Into:Candy_Targets';
		BULK INSERT bronze.Candy_Targets
		FROM 'C:\SQLData\Candy\Candy_Targets.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> ------------';

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: uszips';
		TRUNCATE TABLE bronze.uszips;

		PRINT '>> Inserting Data Into:uszips';
		BULK INSERT bronze.uszips
		FROM 'C:\SQLData\Candy\uszips.csv'
		WITH (
			FORMAT = 'CSV',
			FIRSTROW = 2,
			CODEPAGE = '65001',
			FIELDQUOTE = '"',
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> ------------';

		SET @batch_end_time = GETDATE();
		PRINT '=====================================';
		PRINT 'Loading Bronze Layer is Completed';
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second,@batch_start_time,@batch_end_time) AS NVARCHAR) + ' seconds';
		PRINT '=====================================';

	END TRY
	BEGIN CATCH
		PRINT '=================================================='
		PRINT 'ERROR OCCURRED DURING LOADING BRONZE LAYER'
		PRINT 'Error Message:' + ERROR_MESSAGE();
		PRINT 'Error Message' + CAST (ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error Message' + CAST (ERROR_STATE() AS NVARCHAR);
		PRINT '=================================================='
	END CATCH
END

/* 
-------------------------------------------------------------------------------------------------------------------------------------------------
                                   DDL SCRIPTS: CREATE BRONZE TABLES
--------------------------------------------------------------------------------------------------------------------------------------------------
Script purpose:
              To load the data into bronze schemas from external csv files
              actions done:
                        truncate 'bronze' tables befor loading the data 
                        use 'BULK INSERT' to fully load data.
Parameters:
             This is an stroe procedure so it accepts no parameters
Usage:
              EXEC bronze.load_bronze;
-----------------------------------------------------------------------------------------------------------------------------------------------------
 */
CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME , @end_time DATETIME,@batch_start_time DATETIME,@batch_end_time DATETIME;
	BEGIN TRY
		SET @batch_start_time = GETDATE();
			PRINT('=======================================================================================');
			PRINT('***Loading bronze layer***');
			PRINT('=======================================================================================');
			PRINT('');
			PRINT('----------------------------------------------------------------------------------------');
			PRINT('**Loading crm table**');
			PRINT('----------------------------------------------------------------------------------------');
			SET @start_time = GETDATE();
			PRINT('>>Truncating table : bronze.crm_cus_info');
			TRUNCATE TABLE bronze.crm_cus_info;
			PRINT('>>Inserting data into table : bronze.crm_cus_info');
			BULK INSERT bronze.crm_cus_info FROM 'E:\Datawarehousing project\crm\cust_info.csv'
			WITH ( 
				FIRSTROW=2,
				FIELDTERMINATOR=',',
				TABLOCK
			);
			SET @end_time = GETDATE();
			PRINT('Load duration:')+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+(' seconds');
			PRINT('----------------------------------------------------------------------------------------');

			SET @start_time = GETDATE();
			PRINT('>>Truncating table : bronze.crm_prd_info');
			TRUNCATE TABLE bronze.crm_prd_info;
			PRINT('>>Inserting data into table : bronze.crm_prd_info');
			BULK INSERT bronze.crm_prd_info FROM 'E:\Datawarehousing project\crm\prd_info.csv'
			WITH ( 
				FIRSTROW=2,
				FIELDTERMINATOR=',',
				TABLOCK
			);
			SET @end_time = GETDATE();
			PRINT('Load duration:')+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+(' seconds');
			PRINT('----------------------------------------------------------------------------------------');

			SET @start_time = GETDATE();
			PRINT('>>Truncating table : bronze.crm_sales_info');
			TRUNCATE TABLE bronze.crm_sales_info;
			PRINT('>>Inserting data into table : bronze.crm_sales_info');
			BULK INSERT bronze.crm_sales_info FROM 'E:\Datawarehousing project\crm\sales_details.csv'
			WITH ( 
				FIRSTROW=2,
				FIELDTERMINATOR=',',
				TABLOCK
			);
			SET @end_time = GETDATE();
			PRINT('Load duration:')+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+(' seconds');
			PRINT('----------------------------------------------------------------------------------------');

			PRINT('----------------------------------------------------------------------------------------');
			PRINT('**Loading erp table**');
			PRINT('----------------------------------------------------------------------------------------');

			SET @start_time = GETDATE();
			PRINT('>>Truncating table : bronze.erp_cust_a12');
			TRUNCATE TABLE bronze.erp_cust_a12;
			PRINT('>>Inserting data into table : bronze.erp_cust_a12');
			BULK INSERT bronze.erp_cust_a12 FROM 'E:\Datawarehousing project\erp\CUST_AZ12.csv'
			WITH ( 
				FIRSTROW=2,
				FIELDTERMINATOR=',',
				TABLOCK
			);
			SET @end_time = GETDATE();
			PRINT('Load duration:')+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+(' seconds');
			PRINT('----------------------------------------------------------------------------------------');

			SET @start_time = GETDATE();
			PRINT('>>Truncating table : bronze.erp_loc_a101');
			TRUNCATE TABLE bronze.erp_loc_a101;
			PRINT('>>Inserting data into table : bronze.erp_loc_a101');
			BULK INSERT bronze.erp_loc_a101 FROM 'E:\Datawarehousing project\erp\LOC_A101.csv'
			WITH ( 
				FIRSTROW=2,
				FIELDTERMINATOR=',',
				TABLOCK
			);
			SET @end_time = GETDATE();
			PRINT('Load duration:')+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+(' seconds');
			PRINT('----------------------------------------------------------------------------------------');

			SET @start_time = GETDATE();
			PRINT('>>Truncating table : bronze.erp_px_cat_g1v2');
			TRUNCATE TABLE bronze.erp_px_cat_g1v2;
			PRINT('>>Inserting data into table : bronze.erp_px_cat_g1v2');
			BULK INSERT bronze.erp_px_cat_g1v2 FROM 'E:\Datawarehousing project\erp\PX_CAT_G1V2.csv'
			WITH ( 
				FIRSTROW=2,
				FIELDTERMINATOR=',',
				TABLOCK
			);
			SET @end_time = GETDATE();
			PRINT('Load duration:')+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+(' seconds');
			PRINT('----------------------------------------------------------------------------------------');

		SET @batch_end_time = GETDATE();
		PRINT('Total load duration:')+CAST(DATEDIFF(second,@batch_start_time,@batch_end_time) AS NVARCHAR)+(' seconds');
	END TRY
	BEGIN CATCH
		PRINT('========================================================================================');
		PRINT('*************ERROR WHILE LOADING BRONZE LAYER*************');
		PRINT('ERROR MESSAGE:')+error_message();
		PRINT('ERROR MESSAGE:')+cast(error_number() AS NVARCHAR);
		PRINT('ERROR MESSAGE:')+cast(error_state() AS NVARCHAR);
		PRINT('========================================================================================');
	END CATCH
END

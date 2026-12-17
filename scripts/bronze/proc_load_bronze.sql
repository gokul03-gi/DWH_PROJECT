CREATE OR ALTER PROCEDURE bronze.load_bronze as
BEGIN
    DECLARE @start_time DATETIME,@end_time DATETIME
    BEGIN TRY
        DECLARE @batch_start_time DATETIME,@batch_end_time DATETIME

        SET @batch_start_time = GETDATE();
        PRINT('==============================================');
        PRINT('LOADING BRONZE LAYER');
        PRINT('==============================================');

        PRINT('----------------------------------------------');
        PRINT('LOADING CRM FILES INTO TABLES');
        PRINT('----------------------------------------------');

        SET @start_time = GETDATE();
        PRINT('>>TRUNCATE crm_cust_info');
        TRUNCATE TABLE bronze.crm_cust_info;

        PRINT('>>INSERTING crm_cust_info');
        BULK INSERT bronze.crm_cust_info
        FROM 'C:\Users\Acer\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT 'Load duration : ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) as NVARCHAR) +'seconds' ;
        PRINT('')

        SET @start_time = GETDATE();
        PRINT('>>TRUNCATE crm_prd_info');
        TRUNCATE TABLE bronze.crm_prd_info;

        PRINT('>>INSERTING crm_prd_info');
        BULK INSERT bronze.crm_prd_info
        FROM 'C:\Users\Acer\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT 'Load duration : ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) as NVARCHAR) +'seconds' ;
        PRINT('')

        SET @start_time = GETDATE();
        PRINT('>>TRUNCATE crm_sales_info');
        TRUNCATE TABLE bronze.crm_sales_details;

        PRINT('>>INSERTING crm_sales_info');
        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Users\Acer\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT 'Load duration : ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) as NVARCHAR) +'seconds' ; 
        PRINT('')
        PRINT('----------------------------------------------');
        PRINT('LOADING ERP FILES INTO TABLES');
        PRINT('----------------------------------------------');

        SET @start_time = GETDATE();
        PRINT('>>TRUNCATE erp_loc_a101');
        TRUNCATE TABLE bronze.erp_loc_a101;

        PRINT('>>INSERTING erp_loc_a101');
        BULK INSERT bronze.erp_loc_a101
        FROM 'C:\Users\Acer\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();
        PRINT 'Load duration : ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) as NVARCHAR) +'seconds';
        PRINT('')
        SET @start_time = GETDATE();
        PRINT('>>TRUNCATE erp_cust_az12');
        TRUNCATE TABLE bronze.erp_cust_az12;

        PRINT('>>INSERTING erp_cust_az12');
        BULK INSERT bronze.erp_cust_az12
        FROM 'C:\Users\Acer\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();
        PRINT 'Load duration : ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) as NVARCHAR) +'seconds';
        PRINT('')
        SET @start_time = GETDATE();
        PRINT('>>TRUNCATE erp_px_cat_g1v2');
        TRUNCATE TABLE bronze.erp_px_cat_g1v2;

        PRINT('>>INSERTING erp_px_cat_g1v2');
        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'C:\Users\Acer\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT 'Load duration : ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) as NVARCHAR) +'seconds';
        PRINT('');
        SET @batch_end_time = GETDATE()
        PRINT 'Total load duration : ' + CAST(DATEDIFF(second,@batch_start_time,@batch_end_time) as NVARCHAR);
    END TRY

    BEGIN CATCH
    PRINT('=====================================');
    PRINT('ERROR OCCURS');
    PRINT('=====================================');
    PRINT('ERROR MESSAGE : ' + ERROR_MESSAGE());
    PRINT 'ERROR LINE : ' + CAST(ERROR_LINE() AS NVARCHAR);
    END CATCH
END

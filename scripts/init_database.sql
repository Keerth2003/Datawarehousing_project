/* 
-------------------------------------------------------------------------------------------------------------------------------------------------
                                   CREATE DATABASE AND SCHEMAS
--------------------------------------------------------------------------------------------------------------------------------------------------
Script purpose:
               To create new database 'datawarehouse' after checking whether the script exist or not, if exists it drops and re-create the database 
               and also it creates three schemas 'bronze','silver', and 'gold'.
-----------------------------------------------------------------------------------------------------------------------------------------------------
Warning:
        This script drops the whole database 'datawarehouse' if exists and all the data present in it is permanently deleted hence proceed with caution
 */
use master;
go
/* drop and recreate the 'datawarehouse' database */ 
if exists(select 1 from sys.databases where name='datawarehouse')
begin
     alter database datawarehouse set single_user with rollback immediate;
     drop database datawarehouse;
end;
go
create database datawarehouse;
go
use datawarehouse;
go
/* creating schemas */
create schema bronze;
go
create schema silver;
go
create schema gold;
go

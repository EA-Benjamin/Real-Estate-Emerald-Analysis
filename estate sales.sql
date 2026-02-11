create database Emerald_real_Estate;
use Emerald_real_Estate;
show tables;

-- Renaming the table name
Rename table `august-2023-sales-data-20251227063325` to estate_sales;

-- Counting rows
select count(*) as rows_ from estate_sales;

-- Checking datatypes for the columns 
describe estate_sales;              

/* To do:
	Change the datatype for client id and make PK
    Drop client phone 
    Replace PH with Rivers
    Create other conditional columns */

-- Previewing the table
Select * from estate_sales;

-- Changing the datatype for client id and making PK
alter table estate_sales
modify `Client ID` varchar(6);

alter table estate_sales
add primary key(`Client ID`);

-- Drop client phone
alter table estate_sales
drop column `Client Phone`;

select * from estate_sales;

-- Replace PH with Rivers
set sql_safe_updates = 0;
start transaction;
update estate_sales
set State = "Rivers"
where State = "PH";
commit;

Select * from estate_sales;


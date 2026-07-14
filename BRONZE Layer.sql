-- When we uploded the tables we have checked on the column types and make sure that there is no null values

-- The only table that has null values are the tabels of london
-- It was discovered during the data import process

-- We want to keep track of data and know where each row came from and when it was loaded

-- Add source_table and load_timestamp to every table in bronze 
-- create a variable
DECLARE @sql NVARCHAR(MAX) = '';

-- loop through all the tabels in Bronze schema
SELECT @sql = @sql +
    'ALTER TABLE BRONZE.' + QUOTENAME(TABLE_NAME) +
    ' ADD source_table NVARCHAR(100) NOT NULL DEFAULT ''' + TABLE_NAME + ''',
       load_timestamp DATETIME NOT NULL DEFAULT GETDATE();' + CHAR(13)
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'BRONZE';

EXEC sp_executesql @sql;
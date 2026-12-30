
SELECT 'Show Tables' AS 'Title';
-- expects to be working with chinook.db

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. .tables .';

.tables

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. TEMPORARY TABLE .';

CREATE TEMPORARY TABLE temp_table1 ( name TEXT );

.tables

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. .tables pattern .';

.tables a%

.tables %ck%

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Use SQL SELECT .';

SELECT 
    name
  FROM 
    sqlite_schema
  WHERE 
    type ='table' AND 
    name NOT LIKE 'sqlite_%';




SELECT 'INDEX Show' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. INDEX Details .';

SELECT
    type, 
    name, 
    tbl_name, 
    sql
  FROM
    sqlite_master
  WHERE
    type = 'index';


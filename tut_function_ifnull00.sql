
-- import customers table data
.read tut_table_customers.sql

SELECT 'Function IFNULL' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. IFNULL .';

UPDATE customers
  SET Fax = NULL
  WHERE Fax = '';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT FirstName,
       LastName,
       Fax
  FROM customers
  ORDER BY FirstName;

SELECT FirstName,
       LastName,
       IFNULL(Fax, 'Call:' || Phone) Fax
  FROM customers
  ORDER BY FirstName;


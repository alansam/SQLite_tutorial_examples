
-- import invoices table data
.read tut_table_invoices.sql

-- import customers table data
.read tut_table_customers.sql

-- window function ROW_NUMBER
SELECT 'Function ROW_NUMBER' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. ROW_NUMBER .';

SELECT
    ROW_NUMBER () OVER ( 
      ORDER BY Country 
    ) RowNum,
    FirstName,
    LastName,
    country 
  FROM
    customers
--LIMIT 50
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    ROW_NUMBER () OVER ( 
      PARTITION BY Country
      ORDER BY FirstName
    ) RowNum,
    FirstName,
    LastName,
    country 
  FROM
    customers
--LIMIT 50
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    *
  FROM
    (
      SELECT
        ROW_NUMBER() OVER (
          ORDER BY
            FirstName
        ) RowNum,
        FirstName,
        LastName,
        Country
      FROM
        customers
    ) t
  WHERE
        RowNum > 20
    AND RowNum <= 30
--LIMIT 50
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

CREATE VIEW Sales 
  AS
  SELECT
      CustomerId,
      FirstName,
      LastName,
      Country,
      SUM( total ) Amount 
    FROM
      invoices 
    INNER JOIN customers USING (CustomerId)
    GROUP BY
      CustomerId
  ;

SELECT * FROM sales
--LIMIT 50
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT 
    Country,
    FirstName,
    LastName,
    Amount
  FROM (
    SELECT 
        Country, 
        FirstName,
        LastName,
        Amount,
        ROW_NUMBER() OVER (
          PARTITION BY country 
          ORDER BY Amount DESC
        ) RowNum
      FROM 
        Sales
  )
  WHERE
    RowNum = 1
  ;



-- import customers table data
.read tut_table_customers.sql

SELECT 'Function COALESCE' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. COALESCE .';

SELECT COALESCE(10, 20) AS '(10, 20)'; -- return 10

SELECT COALESCE(NULL, 20, 10) AS '(NULL, 20, 10)'; -- returns 20

UPDATE customers
  SET company = NULL
  WHERE company = '';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    firstname,
    lastname,
    company
  FROM customers
  ORDER BY firstname;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. COALESCE .';

SELECT
    firstname,
    lastname,
    coalesce(company, 'Individual') Entity
  FROM customers
  ORDER BY firstname;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Expression .';

CREATE TABLE IF NOT EXISTS memberships (
    membership_id INTEGER PRIMARY KEY,
    program_name  TEXT    NOT NULL,
    net_price     NUMERIC NOT NULL,
    discount      NUMERIC
  );

INSERT INTO memberships (program_name, net_price, discount)
  VALUES ('1 Month', 100, null),
         ('3 Months', 300, 10),
         ('6 Months', 600, 30);

SELECT * FROM memberships;

SELECT program_name,
       (net_price - discount) AS amount
  FROM memberships;

SELECT program_name,
       (net_price - coalesce(discount, 0) ) AS amount
  FROM memberships;

SELECT program_name,
       net_price,
       discount,
       (net_price - coalesce(discount, 0) ) AS amount
  FROM memberships;


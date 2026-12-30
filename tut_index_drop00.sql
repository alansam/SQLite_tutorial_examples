
SELECT 'DROP INDEX' AS 'Title';

CREATE TABLE customers(
    id    INTEGER PRIMARY KEY,
    name  TEXT NOT NULL,
    email TEXT UNIQUE    
  );

CREATE INDEX customer_name 
  ON customers (name);

CREATE UNIQUE INDEX customer_email
  ON customers (email);

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. INDEX CREATE .';

SELECT type, name, tbl_name, sql
  FROM sqlite_master
  WHERE type = 'index';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. INDEX DROP .';

DROP INDEX customer_name;

SELECT type, name, tbl_name, sql
  FROM sqlite_master
  WHERE type = 'index';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. INDEX DROP .';

DROP INDEX customer_email;

SELECT type, name, tbl_name, sql
  FROM sqlite_master
  WHERE type = 'index';



SELECT 'Constraint : NOT NULL' AS 'Title';

CREATE TABLE suppliers(
    supplier_id INTEGER PRIMARY KEY,
    name        TEXT NOT NULL
    );

INSERT INTO suppliers (name)
  VALUES  ('ABC Corp'),
          ('XYZ Corp'),
          ('HP');

SELECT * FROM suppliers;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

INSERT INTO suppliers (name)
  VALUES (NULL);

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

SELECT
    supplier_id AS 's_Id',
    name        AS 'Supplier'
  FROM suppliers;


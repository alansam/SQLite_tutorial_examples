
SELECT 'Constraint : CHECK - Add to existing table' AS 'Title';

BEGIN;

CREATE TABLE products (
    product_id    INTEGER         PRIMARY KEY,
    product_name  TEXT            NOT NULL,
    list_price    DECIMAL (10, 2) NOT NULL,
    discount      DECIMAL (10, 2) NOT NULL
      DEFAULT 0
    );

INSERT INTO products (product_name, list_price, discount)
  VALUES  ('New Product', 900,  15),
          ('New XFactor', 1000, 10);

INSERT INTO products (product_name, list_price)
  VALUES  ('Old Product', 750),
          ('Old XFactor', 1100);

SELECT * FROM products;

COMMIT;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

BEGIN;

CREATE TABLE new_products (
    product_id    INTEGER         PRIMARY KEY,
    product_name  TEXT            NOT NULL,
    list_price    DECIMAL (10, 2) NOT NULL,
    discount      DECIMAL (10, 2) NOT NULL
      DEFAULT 0,
    CHECK (list_price >= discount AND 
           discount   >= 0 AND 
           list_price >= 0) 
    );

-- copy data from old table to the new one
INSERT INTO new_products
  SELECT * FROM products;

-- drop the old table
DROP TABLE products;

-- rename new table to the old one
ALTER TABLE new_products
  RENAME TO products;

COMMIT;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

SELECT * FROM products;



SELECT 'Function NULLIF' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. NULLIF .';

SELECT nullif(9, 0), nullif(0, 0), nullif(0, 9);

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. NULLIF .';

CREATE TABLE IF NOT EXISTS products (
    name     TEXT    NOT NULL,
    price    NUMERIC NOT NULL,
    discount NUMERIC DEFAULT 0,
    CHECK (price    >= 0 AND 
           discount >= 0 AND 
           price    >  discount) 
  );

INSERT INTO products (name, price, discount)
  VALUES ('Apple iPhone',   700,  0), 
         ('Samsung Galaxy', 600, 10), 
         ('Google Nexus',   399, 20);

SELECT * FROM products;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. NULLIF .';

SELECT COUNT(NULLIF(discount, 0)) discount_products
  FROM products;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. count .';

SELECT count(*)
  FROM products
  WHERE discount > 0;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. count( case ) .';

SELECT COUNT( CASE
                WHEN discount = 0 THEN
                  NULL
                ELSE
                  1
              END)
  FROM products;


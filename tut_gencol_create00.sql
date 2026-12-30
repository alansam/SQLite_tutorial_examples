
SELECT 'Generated Column' AS 'Title';

CREATE TABLE products (
    name      TEXT NOT NULL,
    price     REAL NOT NULL,
    discount  REAL NOT NULL,
    tax       REAL NOT NULL,
    net_price REAL GENERATED ALWAYS 
      AS (price * (1 - discount) * (1 + tax))
  );

INSERT INTO products (name, price, discount, tax)
  VALUES ('ABC Widget', 100, 0.05, 0.07);

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT * FROM products;


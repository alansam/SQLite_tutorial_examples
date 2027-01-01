
-- window function CUME_DIST
SELECT 'Function CUME_DIST' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. CUME_DIST .';

CREATE TABLE products (
    id    INTEGER PRIMARY KEY,
    name  TEXT NOT NULL,
    color TEXT NOT NULL,
    price REAL NOT NULL 
  );

INSERT INTO products
    (name, color, price)
  VALUES
    ('A', 'red',   100),
    ('B', 'red',   200),
    ('C', 'red',   200),
    ('D', 'black', 300),
    ('E', 'black', 400),
    ('F', 'white', 500)
  ;

SELECT * FROM products;

SELECT
    name,
    CUME_DIST() OVER (
      ORDER BY
        price
    ) PriceCumulativeDistribution
  FROM
    products
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    name,
    color,
    price,
    CUME_DIST() OVER (
      PARTITION BY color
      ORDER BY price
    ) PriceCumulativeDistribution
  FROM
    products
  ORDER BY color
  ;



SELECT 'Generated Column' AS 'Title';

CREATE TABLE products(
    id    INT PRIMARY KEY,
    name  TEXT NOT NULL,
    price REAL NOT NULL DEFAULT 0
  ) STRICT;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. constraint fail .';

INSERT INTO products (id, name, price)
  VALUES (NULL, 'A', 9.99);

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. constraint ok .';

INSERT INTO products (id, name, price)
  VALUES (1, 'A', 9.99);

SELECT * FROM products;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. AUTOINCREMENT .';

DROP TABLE IF EXISTS products;

CREATE TABLE products (
    id    INTEGER PRIMARY KEY,
    name  TEXT NOT NULL,
    price REAL NOT NULL DEFAULT 0
  ) STRICT;

INSERT INTO products (id, name, price)
  VALUES( NULL, 'A', 9.99);

INSERT INTO products (id, name, price)
  VALUES (NULL, 'B', 10.99);

SELECT * FROM products;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. AUTOINCREMENT+ .';

INSERT INTO products (name, price)
  VALUES ('C', 5.59);

SELECT * FROM products;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Convert .';

INSERT INTO products (name, price)
  VALUES ('D', '4.49'); -- <- text data

SELECT * FROM products;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Convert Fail .';

INSERT INTO products  (name, price)
  VALUES ('E', 'O.99'); -- < O.99 in not a numeric zero

SELECT * FROM products;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Type ANY strict .';

CREATE TABLE t1(c ANY) STRICT;

INSERT INTO t1 (c) VALUES('0001');

SELECT c, TYPEOF(c) FROM t1;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Type ANY unstrict.';

CREATE TABLE t2 (c ANY);

INSERT INTO t2(c) VALUES('0001');

SELECT c, TYPEOF(c) FROM t2;


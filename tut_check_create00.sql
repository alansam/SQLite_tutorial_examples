
SELECT 'Constraint : CHECK' AS 'Title';

CREATE TABLE contacts (
    contact_id  INTEGER PRIMARY KEY,
    first_name  TEXT    NOT NULL,
    last_name   TEXT    NOT NULL,
    email       TEXT,
    phone       TEXT    NOT NULL
    CHECK (length(phone) >= 10) 
  );

INSERT INTO contacts (first_name, last_name, phone)
  VALUES  ('John', 'Doe', '408123456');

SELECT * FROM contacts;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

INSERT INTO contacts (first_name, last_name, phone)
  VALUES  ('John', 'Doe', '(408)-123-456'),
          ('John', 'Doe', '408123456');

SELECT * FROM contacts;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

INSERT INTO contacts (first_name, last_name, phone)
  VALUES  ('John', 'Doe', '(408)-123-456'),
          ('John', 'Doe', '4081234567'),
          ('John', 'Doe', '(408) 123-4567'),
          ('John', 'Doe', '408-123-4567');

SELECT * FROM contacts;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

CREATE TABLE products (
    product_id    INTEGER         PRIMARY KEY,
    product_name  TEXT            NOT NULL,
    list_price    DECIMAL (10, 2) NOT NULL,
    discount      DECIMAL (10, 2) NOT NULL
      DEFAULT 0,
    CHECK (list_price >= discount AND 
           discount   >= 0 AND 
           list_price >= 0) 
    );

INSERT INTO products (product_name, list_price, discount)
  VALUES  ('New Product', 900,  1000);

SELECT * FROM products;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

INSERT INTO products (product_name, list_price, discount)
  VALUES  ('New XFactor', 1000, -10);

SELECT * FROM products;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

INSERT INTO products (product_name, list_price, discount)
  VALUES  ('New Product', 900,  15),
          ('New XFactor', 1000, 10);

INSERT INTO products (product_name, list_price)
  VALUES  ('Old Product', 750),
          ('Old XFactor', 1100);

SELECT * FROM products;


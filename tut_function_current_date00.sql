
SELECT 'Function CURRENT_DATE' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. CURRENT_DATE .';

SELECT CURRENT_DATE;

SELECT
    'date(current_date, ''localtime'')' 'input',
    date(current_date, 'localtime') local_date;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

CREATE TABLE members(
    id            INTEGER PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    date_of_birth TEXT NOT NULL
  );

INSERT INTO members (name, date_of_birth) 
  VALUES
    ('John Doe',        '1999-06-17'),
    ('Jane Smith',      '1998-09-01'),
    ('Alice Boutique',  '1998-11-10')
  RETURNING *;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT 
    name, 
    date_of_birth, 
    current_date as today,
    CAST(((julianday(current_date) - julianday(date_of_birth)) / 365.25) AS INTEGER) age
  FROM 
    members 
  ORDER BY 
    name;

CREATE TABLE purchase_requests (
    id              INTEGER PRIMARY KEY, 
    product_name    TEXT NOT NULL, 
    quantity        INT NOT NULL,
    requested_date  DATE DEFAULT current_date
  );

INSERT INTO
  purchase_requests (product_name, quantity)
  VALUES
    ('Laptop', 20);

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT * FROM purchase_requests;


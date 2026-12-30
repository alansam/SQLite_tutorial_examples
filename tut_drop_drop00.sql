
SELECT 'DROP TABLE' AS 'Title';

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS people (
    person_id   INTEGER PRIMARY KEY,
    first_name  TEXT,
    last_name   TEXT,
    address_id  INTEGER,
    FOREIGN KEY (address_id)
      REFERENCES addresses (address_id)
  );

CREATE TABLE IF NOT EXISTS addresses (
    address_id  INTEGER PRIMARY KEY,
    house_no    TEXT,
    street      TEXT,
    city        TEXT,
    postal_code TEXT,
    country     TEXT
  );

INSERT INTO addresses ( house_no, street, city, postal_code, country )
  VALUES ( '3960', 'North 1st Street', 'San Jose ', '95134', 'USA ' );

INSERT INTO people ( first_name, last_name, address_id )
  VALUES ( 'John', 'Doe', 1 );

SELECT * FROM addresses;

SELECT * FROM people;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    p.first_name  AS '(P) First Name',
    p.last_name   AS '(P) Last Name',
    a.house_no    AS '(A) House No.',
    a.street      AS '(A) Street',
    a.city        AS '(A) City',
    a.postal_code AS '(A) PostCode',
    a.country     AS '(A) Country'
  FROM people p
  INNER JOIN addresses a USING (address_id);

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. constraint fail .';

.schema

DROP TABLE addresses;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. constraint ok .';

PRAGMA foreign_keys = OFF;

DROP TABLE addresses;

UPDATE people
  SET address_id = NULL;

PRAGMA foreign_keys = ON;

SELECT * FROM people;

.schema



SELECT 'CREATE UNIQUE INDEX' AS 'Title';

CREATE TABLE contacts (
    first_name  TEXT NOT NULL,
    last_name   TEXT NOT NULL,
    email       TEXT NOT NULL
  );

CREATE UNIQUE INDEX idx_contacts_email 
  ON contacts (email);

INSERT INTO contacts (first_name, last_name, email)
  VALUES ('John', 'Doe', 'john.doe@sqlitetutorial.net');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. INSERT Fail .';

INSERT INTO contacts (first_name, last_name, email)
  VALUES ('Johny', 'Doe', 'john.doe@sqlitetutorial.net');

INSERT INTO contacts (first_name, last_name, email)
  VALUES  ('David', 'Brown', 'david.brown@sqlitetutorial.net'),
          ('Lisa',  'Smith', 'lisa.smith@sqlitetutorial.net');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SELECT .';

SELECT
    first_name,
    last_name,
    email
  FROM
    contacts
  WHERE
    email = 'lisa.smith@sqlitetutorial.net';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. EXPLAIN .';

EXPLAIN QUERY PLAN 
  SELECT
    first_name,
    last_name,
    email
  FROM
    contacts
  WHERE
    email = 'lisa.smith@sqlitetutorial.net';

